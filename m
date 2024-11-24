From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitstatus on x86_64-darwin
Date: Sun, 24 Nov 2024 14:56:27 +0000
Message-ID: <358116.c2496045602@nixpkgs.nixlore.dev>
In-Reply-To: <358116@nixpkgs.nixlore.dev>
References: <358116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358116#issuecomment-2496045602
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following change in [`pkgs/by-name/gi/gitstatus
/romkatv_libgit2.nix`](https://github.com/NixOS/nixpkgs/blob/ae30ebbdb20849823450abfb8c9618bde45a4aa4/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix#L3-L15) (see also [this patch](https://github.com/pitkling/nixpkgs/commit/8e6a4cd9965c49dd5ef5d76f22e65ee211b08371)) preserves the static linking and seems to work for me on both `x86_64-darwin` and `aarch64-darwin`:

```nix
(libgit2.override { staticBuild = true; }).overrideAttrs (oldAttrs: {
  cmakeFlags = oldAttrs.cmakeFlags ++ [
    "-DBUILD_CLAR=OFF"
    "-DREGEX_BACKEND=builtin"
    "-DUSE_BUNDLED_ZLIB=ON"
    "-DUSE_GSSAPI=OFF"
    "-DUSE_HTTPS=OFF"
    "-DUSE_HTTP_PARSER=builtin" # overwritten from libgit2
    "-DUSE_NTLMCLIENT=OFF"
    "-DUSE_SSH=OFF"
    "-DZERO_NSEC=ON"
  ];
```

Again, no idea why this affects only `x86_64-darwin`… Seems like the `staticBuild` argument is affecting other parts hidden inside `mkDerivation`.
