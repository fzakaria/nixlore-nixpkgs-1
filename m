From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] givaro: fix gcc-14 /clang-19 builds
Date: Wed, 01 Jan 2025 13:07:25 +0000
Message-ID: <369897.rc1900395062@nixpkgs.nixlore.dev>
In-Reply-To: <369897.patch.63f98d466e67@nixpkgs.nixlore.dev>
References: <369897@nixpkgs.nixlore.dev> <369897.patch.63f98d466e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369897#discussion_r1900395062
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/givaro/default.nix b/pkgs/development/libraries/givaro/default.nix
> @@ -31,6 +31,16 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/linbox-team/givaro/commit/a81d44b3b57c275bcb04ab00db79be02561deaa2.patch";
>        hash = "sha256-sSk+VWffoEjZRTJcHRISLHPyW6yuvI1u8knBOfxNUIE=";
>      })
> +    (fetchpatch {

```suggestion
    # https://github.com/linbox-team/givaro/issues/226
    (fetchpatch {
```

The gcc14 patch is a lot longer than just the required fix. This is OK, but it's worth including a link to the issue (as proposed) for ease of verification.
