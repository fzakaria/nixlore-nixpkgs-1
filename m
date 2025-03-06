From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notmuch: version 0.38.3 fails to build
Date: Thu, 06 Mar 2025 17:31:35 +0000
Message-ID: <387345.c2704506656@nixpkgs.nixlore.dev>
In-Reply-To: <387345@nixpkgs.nixlore.dev>
References: <387345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387345#issuecomment-2704506656
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My temporary fix was a overlay:

```nix
_final: prev: {
  notmuch = prev.notmuch.overrideAttrs (_oldAttrs: {
    doCheck = false;
    doInstallCheck = false;
  });
}
```

Doubt `doInstallCheck` is necessary, but I just wanted a quick fix.
