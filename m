From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dqlite: fix build
Date: Sun, 08 Jun 2025 10:33:33 +0000
Message-ID: <414922.rc2134613363@nixpkgs.nixlore.dev>
In-Reply-To: <414922.patch.72b35ccd9d39@nixpkgs.nixlore.dev>
References: <414922@nixpkgs.nixlore.dev> <414922.patch.72b35ccd9d39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414922#discussion_r2134613363
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dq/dqlite/package.nix b/pkgs/by-name/dq/dqlite/package.nix
> @@ -22,6 +23,13 @@ stdenv.mkDerivation rec {
>      hash = "sha256-7ou077ozbpH21PcvEEcprr4UYJ/X398Ph9dh5C3YyBQ=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/canonical/dqlite/commit/be453628ce782167f6652c055e600908e2641da7.patch";

```suggestion
      url = "https://github.com/canonical/dqlite/commit/be453628ce782167f6652c055e600908e2641da7.patch?full_index=1";
```

Always use it, as GitHub has a habit of  using truncated index hash which leads to hash mismatches later on when the repo gets bigger in terms of history.

Note, this and the above fetchpatch2 change will change the hash so you'll need to regenerate it.
