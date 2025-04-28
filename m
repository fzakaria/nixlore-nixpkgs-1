From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.opensnitch-ebpf: remove linux.dev references
Date: Mon, 28 Apr 2025 12:40:14 +0000
Message-ID: <391352.rc2063573715@nixpkgs.nixlore.dev>
In-Reply-To: <391352.patch.526fe2144788@nixpkgs.nixlore.dev>
References: <391352@nixpkgs.nixlore.dev> <391352.patch.526fe2144788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391352#discussion_r2063573715
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/opensnitch-ebpf/default.nix b/pkgs/os-specific/linux/opensnitch-ebpf/default.nix
> @@ -46,6 +48,7 @@ stdenv.mkDerivation rec {
>      for file in opensnitch*.o; do
>        install -Dm644 "$file" "$out/etc/opensnitchd/$file"
>      done
> +    find "$out" -type f -exec remove-references-to -t ${kernel.dev}/lib/modules/${kernel.modDirVersion}/ '{}' +

A comment referencing the issue or PR here about what this command does would be good
