From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-isearch: unstable-2022-03-24 -> 2.20220925.4.0a-unstable-2025-03-16
Date: Fri, 04 Apr 2025 16:29:51 +0000
Message-ID: <393952.rc2029118610@nixpkgs.nixlore.dev>
In-Reply-To: <393952.patch.1f66861968c4@nixpkgs.nixlore.dev>
References: <393952@nixpkgs.nixlore.dev> <393952.patch.1f66861968c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393952#discussion_r2029118610
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
> @@ -51,10 +51,10 @@ stdenv.mkDerivation {
>      cp ../lib/*.so $out/lib/

Replace `postInstall` with the following:

```nix
  installPhase = ''
    runHook preInstall

    mkdir -p $out/{bin,lib}

    cp ../bin/{Iindex,Isearch,Iutil,Idelete,zpresent,Iwatch,zipper} $out/bin
    cp ../lib/*.so $out/lib/

    runHook postInstall
  '';
```

Then, in the `makeFlags`, remove the `INSTALL` variable.
