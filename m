From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: Prevent lock file creation in with-extensions directory
Date: Wed, 25 Jun 2025 19:27:19 +0000
Message-ID: <415412.rc2167460646@nixpkgs.nixlore.dev>
In-Reply-To: <415412.rc2165898275@nixpkgs.nixlore.dev>
References: <415412@nixpkgs.nixlore.dev> <415412.rc2165898275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415412#discussion_r2167460646
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build-extension.nix b/pkgs/tools/security/ghidra/build-extension.nix
> @@ -58,6 +58,11 @@ let
>              mkdir -p $out/lib/ghidra/Ghidra/Extensions
>              unzip -d $out/lib/ghidra/Ghidra/Extensions dist/*.zip
>  
> +            # Prevent attempted creation of plugin lock files in the Nix store.
> +            for i in $out/lib/ghidra/Ghidra/Extensions/*; do
> +              touch $i/.dbDirLock

Yeah... Nixpkgs will likely never support configuring a `builtins.storePath` with spaces in it
