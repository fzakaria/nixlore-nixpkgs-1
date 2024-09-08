From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nbconflux: fix broken build by replacing versioned code
Date: Sun, 08 Sep 2024 23:14:00 +0000
Message-ID: <340615.r2288621491@nixpkgs.nixlore.dev>
In-Reply-To: <340615@nixpkgs.nixlore.dev>
References: <340615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340615#pullrequestreview-2288621491
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The file you’re patching is a vendored copy of [Versioneer](https://github.com/python-versioneer/python-versioneer). I think we should simply de‐vendor it; if you grep the Nixpkgs tree for `versioneer` you’ll find instances of this pattern:

```nix
  postPatch = ''
    # Remove vendorized versioneer.py
    rm versioneer.py
  '';

  build-system = [
    setuptools
    versioneer
  ];
```
