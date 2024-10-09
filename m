From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.2.13 -> 4.3.0
Date: Wed, 09 Oct 2024 19:04:37 +0000
Message-ID: <337545.rc1794069979@nixpkgs.nixlore.dev>
In-Reply-To: <337545.rc1792600786@nixpkgs.nixlore.dev>
References: <337545@nixpkgs.nixlore.dev> <337545.rc1792600786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337545#discussion_r1794069979
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/yarn.nix b/pkgs/servers/mastodon/yarn.nix
> @@ -0,0 +1,34 @@
> [...]
> +  stdenvNoCC,
> +  yarn-berry,
> +  cacert,
> +  src,
> +  hash,
> +}:
> +stdenvNoCC.mkDerivation {
> +  name = "yarn-deps";

error:
```
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'mastodon-4.3.0'
         whose name attribute is located at /home/lafiel/works/src-nix/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'mastodonModules' of derivation 'mastodon-4.3.0'
         at /home/user/works/src-nix/nixpkgs/pkgs/servers/mastodon/default.nix:26:3:
           25|
           26|   mastodonModules = stdenv.mkDerivation {
             |   ^
           27|     pname = "${pname}-modules";

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: undefined variable 'version'
       at /home/user/works/src-nix/nixpkgs/pkgs/servers/mastodon/yarn.nix:10:11:
            9|   pname = "yarn-deps";
           10|   inherit version;
             |           ^
           11|   nativeBuildInputs = [
```
