From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mypaint
Date: Thu, 02 Jan 2025 23:59:22 +0000
Message-ID: <348748.c2568535980@nixpkgs.nixlore.dev>
In-Reply-To: <348748@nixpkgs.nixlore.dev>
References: <348748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348748#issuecomment-2568535980
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yeus You can disable tests as a workaround with `doCheck = false`

Here's an overlay for that:
```nix
  nixpkgs.overlays = [
    (final: prev: {
      mypaint = prev.mypaint.overrideAttrs (o: {
        doInstallCheck = false;
      });
    })
  ];
```
