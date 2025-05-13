From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq: crashes on launch on aarch64-darwin
Date: Tue, 13 May 2025 13:25:53 +0000
Message-ID: <404821.c2876522492@nixpkgs.nixlore.dev>
In-Reply-To: <404821@nixpkgs.nixlore.dev>
References: <404821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404821#issuecomment-2876522492
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@patmuk If you want to test this PR, use `nix run` (see the comments above).
If you are trying to fix the Logseq build on Darwin, consider using overrideAttrs (see the comments above).
If you want to apply this PR ASAP for other reason, you might want to look into `pkgs.applyPatches` (slightly slow).
  
```nix
nixpkgs-patched = pkgs.applyPatches {
  name = "nixpkgs-patched-395916";
  src = inputs.nixpkgs;
  patches = [
    (pkgs.fetchpatch {
      url = "https://github.com/NixOS/nixpkgs/commit/4b3cce3e9fd01106e7157c0e44e7db3f917656a3.patch";
      hash = "";
    })

    (pkgs.fetchpatch {
      url = "https://github.com/NixOS/nixpkgs/commit/ad94e1b472f3080eaef44de398f3bab923f9cc45.patch";
      hash = "";
    })
  ];
};

pkgs-patched = import nixpkgs-patched { inherit (pkgs.stdenvNoCC.hostPlatform) system; };
```
