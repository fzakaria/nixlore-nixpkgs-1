From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cloudflared: move igress type from attrset to list of attrsets
Date: Sun, 07 Dec 2025 03:19:59 +0000
Message-ID: <417377.c3621545263@nixpkgs.nixlore.dev>
In-Reply-To: <417377@nixpkgs.nixlore.dev>
References: <417377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417377#issuecomment-3621545263
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone interested, here is a overriden module: https://github.com/arunoruto/flake/blob/d5330d2af21937908523ed05fa993ecc7b2316ee/modules/nixos/services/network/cloudflared/new.nix

I will be testing it, until I make a propper PR. The legacy config is still available, but maybe it will be depricated after the list option is introduced.

diff:
```diff
156a157,187
>
>   ingressRule = {
>     options = {
>       inherit originRequest;
>
>       hostname = lib.mkOption {
>         type = with lib.types; nullOr str;
>         default = null;
>         description = ''
>           The hostname to match.
>           Required if `ingress` is defined as a list.
>           If `ingress` is defined as an attribute set, this is automatically set to the attribute key.
>         '';
>         example = "tunnel.example.com";
>       };
>
>       service = lib.mkOption {
>         type = with lib.types; nullOr str;
>         default = null;
>         description = "Service to pass the traffic.";
>         example = "http://localhost:80";
>       };
>
>       path = lib.mkOption {
>         type = with lib.types; nullOr str;
>         default = null;
>         description = "Path filter. If not specified, all paths will be matched.";
>         example = "/*.(jpg|png|css|js)";
>       };
>     };
>   };
254,291d284
<                 type =
<                   with lib.types;
<                   attrsOf (
<                     either str (
<                       submodule (
<                         { hostname, ... }:
<                         {
<                           options = {
<                             inherit originRequest;
<
<                             service = lib.mkOption {
<                               type = with lib.types; nullOr str;
<                               default = null;
<                               description = ''
<                                 Service to pass the traffic.
<
<                                 See [Supported protocols](https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/configuration/local-management/ingress/#supported-protocols).
<                               '';
<                               example = "http://localhost:80, tcp://localhost:8000, unix:/home/production/echo.sock, hello_world or http_status:404";
<                             };
<
<                             path = lib.mkOption {
<                               type = with lib.types; nullOr str;
<                               default = null;
<                               description = ''
<                                 Path filter.
<
<                                 If not specified, all paths will be matched.
<                               '';
<                               example = "/*.(jpg|png|css|js)";
<                             };
<
<                           };
<                         }
<                       )
<                     )
<                   );
<                 default = { };
294,295c287,290
<
<                   See [Ingress rules](https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/configuration/local-management/ingress/).
---
>                   Can be defined as:
>                   1. An attribute set (Legacy): `{"hostname" = "service";}` or `{"hostname" = { service = "..."; };}`.
>                   2. A list (Recommended): `[ { hostname = "..."; service = "..."; } ... ]`.
>                      The list format allows explicit ordering of rules and multiple rules per hostname.
297,300c292,313
<                 example = {
<                   "*.domain.com" = "http://localhost:80";
<                   "*.anotherone.com" = "http://localhost:80";
<                 };
---
>                 type =
>                   with lib.types;
>                   oneOf [
>                     (listOf (submodule ingressRule))
>                     (attrsOf (either str (submodule ingressRule)))
>                   ];
>                 default = { };
>                 example = [
>                   {
>                     hostname = "api.example.com";
>                     path = "/v1";
>                     service = "http://localhost:8080";
>                   }
>                   {
>                     hostname = "api.example.com";
>                     service = "http://localhost:80";
>                   }
>                   {
>                     hostname = "static.example.com";
>                     service = "http://localhost:8081";
>                   }
>                 ];
345,349c358,375
<         filterIngressSet = lib.filterAttrs (_: v: builtins.typeOf v == "set");
<         filterIngressStr = lib.filterAttrs (_: v: builtins.typeOf v == "string");
<
<         ingressesSet = filterIngressSet tunnel.ingress;
<         ingressesStr = filterIngressStr tunnel.ingress;
---
>         processedIngress =
>           if builtins.isList tunnel.ingress then
>             map filterConfig tunnel.ingress
>           else
>             lib.concatLists (
>               lib.mapAttrsToList (
>                 key: val:
>                 if builtins.isString val then
>                   [
>                     {
>                       hostname = key;
>                       service = val;
>                     }
>                   ]
>                 else
>                   [ (filterConfig (val // { hostname = key; })) ]
>               ) tunnel.ingress
>             );
356,368c382
<           ingress =
<             (map (
<               key:
<               {
<                 hostname = key;
<               }
<               // lib.getAttr key (filterConfig (filterConfig ingressesSet))
<             ) (lib.attrNames ingressesSet))
<             ++ (map (key: {
<               hostname = key;
<               service = lib.getAttr key ingressesStr;
<             }) (lib.attrNames ingressesStr))
<             ++ [ { service = tunnel.default; } ];
---
>           ingress = processedIngress ++ [ { service = tunnel.default; } ];
```
