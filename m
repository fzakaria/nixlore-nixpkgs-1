From: "AnotherBrynAlt" <AnotherBrynAlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: warp-terminal
Date: Thu, 14 Mar 2024 09:32:18 +0000
Message-ID: <295553.c1997018273@nixpkgs.nixlore.dev>
In-Reply-To: <295553@nixpkgs.nixlore.dev>
References: <295553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295553#issuecomment-1997018273
X-GitHub-Login: AnotherBrynAlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, people can build warp-terminal via:

```
let
  warp-terminal-overlay = final: prev: {
      warp-terminal = prev.warp-terminal.overrideAttrs {
        src = prev.fetchurl {
          url = "https://releases.warp.dev/stable/v0.2024.03.05.08.02.stable_01/warp-terminal-v0.2024.03.05.08.02.stable_01-1-x86_64.pkg.tar.zst";
          hash = "sha256-SZ4CR8KjGYIysuARGDmHcpFWavebqAIBhalWeRqh9C8=";
        };
      };
    };
in
  nixpkgs.overlays = [warp-terminal-overlay];
```
