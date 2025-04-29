From: "x-zvf" <x-zvf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pympress
Date: Tue, 29 Apr 2025 07:57:54 +0000
Message-ID: <402528.c2837854652@nixpkgs.nixlore.dev>
In-Reply-To: <402528@nixpkgs.nixlore.dev>
References: <402528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402528#issuecomment-2837854652
X-GitHub-Login: x-zvf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by setuptools version >=78, and is known and fixed upstream;
 https://github.com/Cimbali/pympress/issues/332
https://github.com/Cimbali/pympress/commit/de80deea6575c2148dbd032e2cc530ade1508331

The issue is, that the project has not made a release since 2023.

Here is an override that builds the latest commit from the master branch
```nix
pympress.overrideAttrs (prev: {
  version = "1.8.5+e5da914";
  src = fetchFromGitHub {
    owner = "Cimbali";
    repo = "pympress";
    rev = "e5da914ecb2f5beb6298225cde510e5ff07d02bc";
    sha256 = "sha256-9n/xfKwN85zqP/5wGjkRbjYo4q40yJE1ABmi40Fz9dk=";
  };
  buildInputs = prev.buildInputs ++ [python3Packages.babel];
})
```

I don't know what the proper way to handle this from the nixos side would be, since we AFAIK don't usually package non-releases.
