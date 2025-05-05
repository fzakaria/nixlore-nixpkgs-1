From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libchewing: 0.6.0 -> 0.9.1
Date: Mon, 05 May 2025 00:28:29 +0000
Message-ID: <403791.r2813640408@nixpkgs.nixlore.dev>
In-Reply-To: <403791@nixpkgs.nixlore.dev>
References: <403791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403791#pullrequestreview-2813640408
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested with HM-based Fcitx5 configuration, NixOS 24.11, overriding `libchewing with`

```nix
{ config, nixpkgs-libchewing, system, ... }
{
  nixpkgs.overlay = [
    (final: previous: {
      libchewing = final.callPackage nixpkgs-libchewing.legacyPackages.${system}.legacyPackages.libchewing.override { };
    })
  ];
}
```

where `nixpkgs-libchewing` points to this PR.

The Chewing input method works as expected.

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
