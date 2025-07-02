From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocdbgapi
Date: Wed, 02 Jul 2025 16:32:20 +0000
Message-ID: <421822.c3028511699@nixpkgs.nixlore.dev>
In-Reply-To: <421822@nixpkgs.nixlore.dev>
References: <421822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421822#issuecomment-3028511699
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After failing a bunch of times, this workaround seems to be getting the buildDocs to not run:

```nix
  nixpkgs.overlays = [ # MARK: Overlays to Fix Packages
      (final: prev: { # Overlay to disable buildDocs for rocdbgapi
        rocmPackages = prev.rocmPackages.overrideScope (rocmFinal: rocmPrev: {
          rocdbgapi = rocmPrev.rocdbgapi.override { buildDocs = false; };
        });
      })
     # ...
  ];
```
