From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use new variant of http2 option for angie package
Date: Thu, 04 Jan 2024 22:46:13 +0000
Message-ID: <277925.rc1442320904@nixpkgs.nixlore.dev>
In-Reply-To: <277925.patch.d11fe979a28c@nixpkgs.nixlore.dev>
References: <277925@nixpkgs.nixlore.dev> <277925.patch.d11fe979a28c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277925#discussion_r1442320904
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -472,7 +472,7 @@ let
>  
>    mkCertOwnershipAssertion = import ../../../security/acme/mk-cert-ownership-assertion.nix;
>  
> -  oldHTTP2 = versionOlder cfg.package.version "1.25.1";
> +  oldHTTP2 = (versionOlder cfg.package.version "1.25.1" && !(cfg.package.pname == "angie" || cfg.package.pname == "angieQuic"));

I'm not sure how openresty or tengine handles this, but neither seems to share the version with nginx. Would this make sense? CC @RaitoBezarius

```suggestion
  oldHTTP2 = (versionOlder cfg.package.version "1.25.1" && (cfg.package.pname == "nginx" || cfg.package.pname == "nginxQuic"));
```
