From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Tue, 06 May 2025 21:32:19 +0000
Message-ID: <404715.rc2076330277@nixpkgs.nixlore.dev>
In-Reply-To: <404715.patch.c5a458434f10@nixpkgs.nixlore.dev>
References: <404715@nixpkgs.nixlore.dev> <404715.patch.c5a458434f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404715#discussion_r2076330277
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/vmlinux-btf.nix b/pkgs/os-specific/linux/systemd/vmlinux-btf.nix
> @@ -0,0 +1,78 @@
> [...]
> +    (linuxManualConfig {
> +      inherit (linuxHeaders) version src;
> +      inherit configfile;
> +      modDirVersion = lib.versions.pad 3 linuxHeaders.version;
> +      allowImportFromDerivation = false;
> +    }).vmlinux;
> +in
> +stdenv.mkDerivation {

this should probably just be `runCommand`
