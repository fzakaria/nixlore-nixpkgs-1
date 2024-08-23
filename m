From: "raceordie690" <raceordie690@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] viber: 16.1.0.37 -> 21.8.0.11
Date: Fri, 23 Aug 2024 17:36:33 +0000
Message-ID: <323215.c2307526476@nixpkgs.nixlore.dev>
In-Reply-To: <323215@nixpkgs.nixlore.dev>
References: <323215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323215#issuecomment-2307526476
X-GitHub-Login: raceordie690
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to still be broken.  **What's the work around?**  I've tried creating the following override but it doesn't override anything.... 

```
  nixpkgs.overlays = [
    ( final: previous: {
      viber = final.unstable.viber.overrideAttrs (oldAttrs: {
        src = final.fetchurl {
          url = "https://web.archive.org/web/20240114085219/https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb";
          sha256 = "sha256-RrObmN21QOm5nk0R2avgCH0ulrfiUIo2PnyYWvQaGVw"; # same hash as original commit in this PR https://github.com/NixO
S/nixpkgs/pull/323215
        };
      });
    })
  ];
```

Robert
