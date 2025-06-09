From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_crosswords:_0.3.12_=E2=86=92_0.3.15?=
Date: Mon, 09 Jun 2025 18:44:44 +0000
Message-ID: <415376.rc2136268064@nixpkgs.nixlore.dev>
In-Reply-To: <415376.rc2136266770@nixpkgs.nixlore.dev>
References: <415376@nixpkgs.nixlore.dev> <415376.rc2136266770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415376#discussion_r2136268064
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crosswords/package.nix b/pkgs/by-name/cr/crosswords/package.nix
> @@ -15,17 +16,18 @@
> [...]
>      repo = "crosswords";
>      rev = version;
> -    hash = "sha256-3RL2LJdIHmDAjXaxqsE0n5UQMsuBJWEMoyAEoSBemR0=";
> +    hash = "sha256-KcHcTjPoQNA5TBXnKgudjBTV/0JbeVMJ09XVAL7SizI=";
>    };
>  
>    nativeBuildInputs = [
> +    cmake

[From the first build](https://github.com/NixOS/nixpkgs/pull/415376/checks?check_run_id=43754361274):

       > Did not find CMake 'cmake'
       > Found CMake: NO
       > Run-time dependency libipuz-0.5 found: NO (tried pkgconfig and cmake)
       > Looking for a fallback subproject for the dependency libipuz-0.5
       > ERROR: Subproject libipuz is buildable: NO
       >
       > meson.build:102:14: ERROR: Automatic wrap-based subproject downloading is disabled

Maybe that part is a red herring, and I just need to fix the meson thing, but I thought I'd start from the top with the errors (/warnings, except there's no way to tell whether it's an error or a warning).
