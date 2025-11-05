From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallrizz: init at 1.4.0
Date: Wed, 05 Nov 2025 16:52:19 +0000
Message-ID: <418368.rc2495341215@nixpkgs.nixlore.dev>
In-Reply-To: <418368.patch.69096c375232@nixpkgs.nixlore.dev>
References: <418368@nixpkgs.nixlore.dev> <418368.patch.69096c375232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418368#discussion_r2495341215
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wallrizz/package.nix b/pkgs/by-name/wa/wallrizz/package.nix

```suggestion
let
  qjsExtLib = fetchFromGitHub {
    owner = "ctn-malone";
    repo = "qjs-ext-lib";
    tag = "0.16.1";
    hash = "sha256-oq8MFXo2grwz11Tv7HMetwYKOpbgMmeqxd1caFBi57U=";
  };

  justjs-scripts = fetchFromGitHub {
    owner = "5hubham5ingh";
    repo = "justjs";
    rev = "10b0c16e5d01ff0d1560d412cd1c19146d45a984";
    hash = "sha256-FWIS6f16wIvTgpEUxhCeYL94Jp8b19X4Nx6oww7sbU0=";
  };
in
stdenv.mkDerivation (finalAttrs: {
  pname = "wallrizz";
  version = "1.3.0";

  src = fetchFromGitHub {
    owner = "5hubham5ingh";
    repo = "WallRizz";
    tag = "v${finalAttrs.version}";
    hash = "sha256-Kuq9rE534Zda2hxj4d0M5cxEV0fL4Gh6dh3NFPgkS6A=";
  };
```

Opinionated: I usually try to move attributes that doesn't belong to `stdenv.mkDerivation` in a `let/in`. I personally find this clearer to review.
