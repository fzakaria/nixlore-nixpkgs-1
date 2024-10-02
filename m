From: "semi710" <semi710@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Mailspring 1.13.3 -> 1.14.0
Date: Wed, 02 Oct 2024 07:30:25 +0000
Message-ID: <342232.c2387805666@nixpkgs.nixlore.dev>
In-Reply-To: <342232@nixpkgs.nixlore.dev>
References: <342232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342232#issuecomment-2387805666
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix

      mailspring = prev.mailspring.overrideAttrs rec {
        version = "1.14.0";
        src = pkgs.fetchurl {
          url =
            "https://github.com/Foundry376/Mailspring/releases/download/${version}/mailspring-${version}-amd64.deb";
          hash = "sha256-ZpmL6d0QkHKKxn+KF1OEDeAb1bFp9uohBobCvblE+L8=";
        };
      };
```

here is how i am building it with an overlay, you can try to update the `hash` in `linux.nix`.

the issue is that now mailspring is starting in tray but not opening the ui.
