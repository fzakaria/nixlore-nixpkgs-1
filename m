From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binwalk: add missing dependencies & versionCheckHook
Date: Tue, 14 Jan 2025 07:42:28 +0000
Message-ID: <373404.rc1914374673@nixpkgs.nixlore.dev>
In-Reply-To: <373404.rc1913639780@nixpkgs.nixlore.dev>
References: <373404@nixpkgs.nixlore.dev> <373404.rc1913639780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373404#discussion_r1914374673
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
> @@ -18,16 +45,42 @@ rustPlatform.buildRustPackage rec {
>      repo = "binwalk";
>      tag = "v${version}";
>      hash = "sha256-em+jOnhCZH5EEJrhXTHmxiwpMcBr5oNU1+5IJ1H/oco=";
> +    fetchSubmodules = true;

Oh, I see. I wasn't sure what modules it fetched, thought it was some rust ones and wanted to get all the optional ones. Gitmodules makes more sense.
