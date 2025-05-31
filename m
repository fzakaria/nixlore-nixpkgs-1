From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sat, 31 May 2025 00:05:59 +0000
Message-ID: <379731.rc2116883693@nixpkgs.nixlore.dev>
In-Reply-To: <379731.patch.c69a7311f62e@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.patch.c69a7311f62e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2116883693
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcr/4.nix b/pkgs/development/libraries/gcr/4.nix
> @@ -80,11 +83,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "--cross-file=${
> +      ini.generate "cross-file.conf" {
> +        binaries =
> +          {
> +            ssh-add = "'${lib.getExe' openssh "ssh-add"}'";
> +            ssh-agent = "'${lib.getExe' openssh "ssh-agent"}'";
> +          }
> +          // (lib.optionalAttrs systemdSupport {

Don't need `(` for an `//` update


```suggestion
          // lib.optionalAttrs systemdSupport {
```
