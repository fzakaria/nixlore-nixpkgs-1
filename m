From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jdk8
Date: Tue, 15 Jul 2025 12:32:58 +0000
Message-ID: <425323.c3073424293@nixpkgs.nixlore.dev>
In-Reply-To: <425323@nixpkgs.nixlore.dev>
References: <425323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425323#issuecomment-3073424293
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the overlay suggested by @magneticflux- would be something like

```nix
nixpkgs.overlays = [
  (final: prev: {
    jdk8 = prev.jdk8.overrideAttrs {
      separateDebugInfo = false;
      __structuredAttrs = false;
    };
  })
];
```
