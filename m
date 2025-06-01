From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sun, 01 Jun 2025 09:33:23 +0000
Message-ID: <379731.rc2118941339@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2118246811@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2118246811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2118941339
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcr/4.nix b/pkgs/development/libraries/gcr/4.nix
> @@ -80,11 +83,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "-Dssh_agent=false"
>      "-Dgpg_path=${lib.getBin gnupg}/bin/gpg"
>      (lib.mesonEnable "systemd" systemdSupport)
> +    "--cross-file=${
> +      ini.generate "cross-file.conf" {
> +        binaries =
> +          {
> +            ssh-add = "'${lib.getExe' openssh "ssh-add"}'";

I think ini makes more sense semantically here, as cross files are really just ini files with extra ways to handle the strings :)
