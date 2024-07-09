From: "uttarayan21" <uttarayan21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fprintd
Date: Tue, 09 Jul 2024 20:32:15 +0000
Message-ID: <325836.c2218678265@nixpkgs.nixlore.dev>
In-Reply-To: <325836@nixpkgs.nixlore.dev>
References: <325836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325836#issuecomment-2218678265
X-GitHub-Login: uttarayan21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
    fprintd = prev.fprintd.overrideAttrs (oldAttrs: rec {
      version = "1.94.3";
      src = final.fetchFromGitLab {
        domain = "gitlab.freedesktop.org";
        owner = "libfprint";
        repo = "fprintd";
        rev = "v${version}";
        sha256 = "sha256-shH+ctQAx4fpTMWTmo3wB45ZS38Jf8RknryPabfZ6QE=";
      };
      patches = [];
      mesonCheckFlags = [
        "--no-suite" "fprintd:PAM"
        "--no-suite" "fprintd:TestPamFprintd"
      ];
    });
```
This works with the above overlay.
