From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When trying to run winetricks from lutris: libgtk-4.so.1: undefined symbol: pango_layout_line_get_length
Date: Sun, 06 Oct 2024 19:05:06 +0000
Message-ID: <285748.c2395546776@nixpkgs.nixlore.dev>
In-Reply-To: <285748@nixpkgs.nixlore.dev>
References: <285748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285748#issuecomment-2395546776
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be fixed in the package itself.
For now, to fix this for now, please add pango to your lutris package install:

```
        (lutris.override {
          extraPkgs = pkgs: [
           ...........
           pango
           ...........
          ];
        })
```
