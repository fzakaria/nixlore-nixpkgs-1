From: "sinh-x" <sinh-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: viber
Date: Mon, 05 Aug 2024 03:41:59 +0000
Message-ID: <330603.c2268112482@nixpkgs.nixlore.dev>
In-Reply-To: <330603@nixpkgs.nixlore.dev>
References: <330603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330603#issuecomment-2268112482
X-GitHub-Login: sinh-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is one issue with latest viber update - https://github.com/NixOS/nixpkgs/pull/323215

it use url downloaded directly from viber instead of former practice using web.archive.org which lead to the hash mismatch issues.

I tried following overlay to fix them

```nix
    viber = final.pkgs.unstable.viber.overrideAttrs (oldAttrs: {
      src = final.fetchurl {
        url = "https://web.archive.org/web/20240114085219/https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb";
        sha256 = "sha256-RrObmN21QOm5nk0R2avgCH0ulrfiUIo2PnyYWvQaGVw"; # same hash as original commit in this PR https://github.com/NixOS/nixpkgs/pull/323215
      };
    });
```

The latest file from viber for linux with the hash `sha256-9WHiI2WlsgEhCPkrQoAunmF6lSb2n5RgQJ2+sdnSShM=` have some hard code that result failed to launch with message that `unable to make change to /opt/viber` on NixOS
