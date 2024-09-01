From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc-toolkit: fix build on darwin
Date: Sun, 01 Sep 2024 18:54:25 +0000
Message-ID: <337522.rc1740177443@nixpkgs.nixlore.dev>
In-Reply-To: <337522.patch.6dd315e82b36@nixpkgs.nixlore.dev>
References: <337522@nixpkgs.nixlore.dev> <337522.patch.6dd315e82b36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337522#discussion_r1740177443
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/roc-toolkit/default.nix b/pkgs/development/libraries/audio/roc-toolkit/default.nix
> @@ -51,10 +51,10 @@ stdenv.mkDerivation rec {
>      ++ lib.optional soxSupport sox
>      ++ lib.optional libsndfileSupport libsndfile;
>  
> -  sconsFlags =
> +  sconsFlags = lib.optionals (!stdenv.isDarwin)

```suggestion
  sconsFlags = lib.optionals (!stdenv.hostPlatform.isDarwin)
```

In case darwin -> linux cross works someday
