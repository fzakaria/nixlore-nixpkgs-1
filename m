From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: don't propagate bin output
Date: Tue, 23 Jul 2024 15:40:51 +0000
Message-ID: <328804.c2245593645@nixpkgs.nixlore.dev>
In-Reply-To: <328804@nixpkgs.nixlore.dev>
References: <328804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328804#issuecomment-2245593645
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says the change broke `gst_all_1.gst-plugins-base` in `staging` as:

```
$ nix build --no-link -f. -L gst_all_1.gst-plugins-base
...
gst-plugins-base> Program wayland-scanner found: NO
gst-plugins-base> gst-libs/gst/gl/meson.build:674:8: ERROR: Problem encountered: Could not find requested Wayland libraries
```
