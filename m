From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhexen2: fix the build against SDL_compat
Date: Thu, 01 May 2025 11:59:26 +0000
Message-ID: <403284.c2844709486@nixpkgs.nixlore.dev>
In-Reply-To: <403284@nixpkgs.nixlore.dev>
References: <403284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403284#issuecomment-2844709486
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at 491d1a58ad0d5dd7b8e9d807d7e98e4ee4d30040 (`SDL1` removal commit) I see `alsa-lib` was propagated in `SDL1`:

```nix
  extraPropagatedBuildInputs = [ ]
     # ...
     ++ lib.optional alsaSupport alsa-lib
```
