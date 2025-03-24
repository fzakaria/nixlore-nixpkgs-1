From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ytermusic: return cargo.lock to git version
Date: Mon, 24 Mar 2025 21:53:42 +0000
Message-ID: <390235.rc2010976303@nixpkgs.nixlore.dev>
In-Reply-To: <390235.patch.23b06f3c70aa@nixpkgs.nixlore.dev>
References: <390235@nixpkgs.nixlore.dev> <390235.patch.23b06f3c70aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390235#discussion_r2010976303
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytermusic/package.nix b/pkgs/by-name/yt/ytermusic/package.nix
> @@ -16,17 +16,12 @@ rustPlatform.buildRustPackage rec {
>      owner = "ccgauche";
>      repo = "ytermusic";
>      rev = "beta-${version}";
> -    hash = "sha256-nu/vedQNs5TgCG1v5qwwDTnFTyXCS2KnLVrnEhCtzCs=";

This should be
```nix
  src = fetchFromGitHub {
    owner = "ccgauche";
    repo = "ytermusic";
    tag = "beta-${version}";
    hash = "sha256-nu/vedQNs5TgCG1v5qwwDTnFTyXCS2KnLVrnEhCtzCs=";
  };
  ```
