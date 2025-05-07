From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ovito
Date: Wed, 07 May 2025 09:19:50 +0000
Message-ID: <404853.c2857816962@nixpkgs.nixlore.dev>
In-Reply-To: <404853@nixpkgs.nixlore.dev>
References: <404853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404853#issuecomment-2857816962
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will it (presumably) be merged soon?

I am not sure.

> Would it be possible to pull `ovito` from your branch, while waiting for it to get merged?

Of course, yes. It is more convenient to use an overlay:

```nix
nixpkgs.overlays = [(final: prev: { ovito = prev.ovito.overrideAttrs  rec {
  version = "3.12.2";
  src = final.fetchFromGitLab {
    owner = "stuko";
    repo = "ovito";
    rev = "v${version}";
    hash = "sha256-qpKQAO2f1TfspqjbCLA/3ERWdMeknKe0a54yd9PZbsA=";
    fetchSubmodules = true;
  };
}; })];
```
