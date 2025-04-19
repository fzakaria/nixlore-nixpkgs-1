From: "vytskalt" <vytskalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kdePackages.qt6gtk2
Date: Sat, 19 Apr 2025 08:23:25 +0000
Message-ID: <399907.c2816606549@nixpkgs.nixlore.dev>
In-Reply-To: <399907@nixpkgs.nixlore.dev>
References: <399907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399907#issuecomment-2816606549
X-GitHub-Login: vytskalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the overlay in case somebody needs it:

```nix
    (final: prev: {
      qt6Packages = prev.qt6Packages.overrideScope (_: kprev: {
        qt6gtk2 = kprev.qt6gtk2.overrideAttrs (_: {
          version = "0.5-unstable-2025-03-04";
          src = final.fetchFromGitLab {
            domain = "opencode.net";
            owner = "trialuser";
            repo = "qt6gtk2";
            rev = "d7c14bec2c7a3d2a37cde60ec059fc0ed4efee67";
            hash = "sha256-6xD0lBiGWC3PXFyM2JW16/sDwicw4kWSCnjnNwUT4PI=";
          };
        });
      });
    })
```
