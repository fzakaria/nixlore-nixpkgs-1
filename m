From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghostty: add wrapper with configuration
Date: Thu, 20 Feb 2025 14:00:53 +0000
Message-ID: <383645.rc1963621444@nixpkgs.nixlore.dev>
In-Reply-To: <383645.patch.24f9932d295a@nixpkgs.nixlore.dev>
References: <383645@nixpkgs.nixlore.dev> <383645.patch.24f9932d295a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383645#discussion_r1963621444
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -1,199 +1,37 @@
> [...]
> -
> -  passthru = {
> -    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
> -      inherit (nixosTests) allTerminfo;
> -      nixos = nixosTests.terminal-emulators.ghostty;
> +if settings == { } then
> +  ghostty-unwrapped
> +else

I am not sure we want this shortcut here. It could affect bugs which are only caused when using the wrapper.
