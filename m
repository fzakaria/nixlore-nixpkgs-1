From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] joplin-desktop: fix unpacking on x86_64-darwin with 7zz
Date: Thu, 05 Dec 2024 02:02:06 +0000
Message-ID: <361912.c2518923587@nixpkgs.nixlore.dev>
In-Reply-To: <361912@nixpkgs.nixlore.dev>
References: <361912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361912#issuecomment-2518923587
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this breaks `joplin-desktop` on aarch64-darwin as the dmg is APFS-based, see https://hydra.nixos.org/build/279770196/nixlog/1.

I propose the following fix:

```nix
  darwin = stdenv.mkDerivation {
    inherit pname version src meta;

    nativeBuildInputs = [ _7zz ];

    unpackPhase = ''
      runHook preUnpack
      7zz x $src || true
      runHook postUnpack
    '';

    sourceRoot = if stdenv.hostPlatform.isx86_64 then "Joplin ${version}" else ".";

    installPhase = ''
      runHook preInstall
      mkdir -p $out/Applications
      cp -R Joplin.app $out/Applications
      runHook postInstall
    '';
  };
```
