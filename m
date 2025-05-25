From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Sun, 25 May 2025 12:08:15 +0000
Message-ID: <404864.rc2106181209@nixpkgs.nixlore.dev>
In-Reply-To: <404864.patch.3fa95e4e9af4@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.patch.3fa95e4e9af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2106181209
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/vmlinux-btf.nix b/pkgs/os-specific/linux/systemd/vmlinux-btf.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  # The actual kernel ELF.
> +  vmlinux = (
> +    linuxManualConfig {
> +      inherit (linuxHeaders) version src;
> +      inherit configfile;
> +      modDirVersion = lib.versions.pad 3 linuxHeaders.version;
> +      allowImportFromDerivation = false;

Aren't the preceding two lines both the defaults?
