From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2025-05-18: Python 3.13
Date: Tue, 27 May 2025 21:36:25 +0000
Message-ID: <408185.c2914122156@nixpkgs.nixlore.dev>
In-Reply-To: <408185@nixpkgs.nixlore.dev>
References: <408185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408185#issuecomment-2914122156
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow fea291d42a72c5220f88c10671d867fb208b1d5f `hotdoc: 0.15 -> 0.17.4` broke `gst_all_1.gst-vaapi` in `staging` as:

```
$ nix build --no-link -f. gst_all_1.gst-vaapi -j1 --keep-going
...
Program hotdoc found: YES (/nix/store/4xa0psmhr8gj57hkj199gnyyigfvlhhb-hotdoc-0.17.4/bin/hotdoc)
Program hotdoc found: YES (/nix/store/4xa0psmhr8gj57hkj199gnyyigfvlhhb-hotdoc-0.17.4/bin/hotdoc)

docs/meson.build:68:8: ERROR: Problem encountered: Documentation enabled but gi-extension missing
```
