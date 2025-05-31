From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sat, 31 May 2025 22:41:12 +0000
Message-ID: <379731.rc2118336196@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2118246811@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2118246811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2118336196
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

No, meson cross files are [expected to be surrounded by `''`](https://mesonbuild.com/Machine-files.html#data-types). I also deemed it overkill to implement a full keyValue writer that does this, when it's only one file, hence why I did it like this
