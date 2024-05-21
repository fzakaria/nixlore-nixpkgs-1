From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: remove unsupported x86_64-darwin
Date: Tue, 21 May 2024 00:05:38 +0000
Message-ID: <312936.rc1607418831@nixpkgs.nixlore.dev>
In-Reply-To: <312936.rc1606100961@nixpkgs.nixlore.dev>
References: <312936@nixpkgs.nixlore.dev> <312936.rc1606100961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312936#discussion_r1607418831
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
> @@ -114,6 +114,6 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
>      changelog = "https://github.com/neovide/neovide/releases/tag/${version}";
>      license = with licenses; [ mit ];
>      maintainers = with maintainers; [ ck3d ];
> -    platforms = platforms.all;
> +    platforms = platforms.linux ++ [ "aarch64-darwin" ];

Also am seeing it broke on aarch64-darwin.. getting a failed test. https://gist.github.com/khaneliman/19234e4a5a7e1e7e6aef5a61bb850de9
