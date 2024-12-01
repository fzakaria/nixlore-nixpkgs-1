From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_protonmail-desktop_1.0.6_=E2=86=92_1.5.1?=
Date: Sun, 01 Dec 2024 22:12:20 +0000
Message-ID: <360886.c2510273540@nixpkgs.nixlore.dev>
In-Reply-To: <360886@nixpkgs.nixlore.dev>
References: <360886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360886#issuecomment-2510273540
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some further context to add. I tried to override the package src directly from the proton website's `.DEB` and despite the successful override and the application launching, it doesn't function correctly. It appears as seen in the attached screenshot below.

```
protonmail-desktop = (pkgs.protonmail-desktop).overrideAttrs (_: {
        src = let
          version = "1.5.1";
        in
        pkgs.fetchurl {
          url = "https://proton.me/download/mail/linux/${version}/ProtonMail-desktop-beta.deb";
          hash = "sha256-PkxJUzSmSeIf/WjXCj5Pne5DHrXnTRib1IqHtbe3lNA=";
        };
      });
```

![image](https://github.com/user-attachments/assets/442dc50b-510e-4d79-9284-c06f172b65c2)
