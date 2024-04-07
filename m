From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: oxyromon
Date: Sun, 07 Apr 2024 12:37:49 +0000
Message-ID: <302098.c2041456995@nixpkgs.nixlore.dev>
In-Reply-To: <302098@nixpkgs.nixlore.dev>
References: <302098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302098#issuecomment-2041456995
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `oxyromon` has a server cargo feature to enable WebUI so I will try to create a nix module to customize the installation process.

Sounds great!

> Would you mind testing the build so far

Here's what I've observed so far. Functionality is all there. Running through the [quick start](https://github.com/alucryd/oxyromon?tab=readme-ov-file#quick-start) and changing configs/running various options all works. Downloading Redump DATs, importing, converting, etc. The only command that doesn't appear to work is `oxyromon info`, which just hangs indefinitely. Possibly an upstream issue.

One observation. In the buildInputs, you have `dolphin`. Shouldn't it be `dolphin-emu` for the `dolphin-tool` RVZ support? For `isoinfo` you might be able to use [one of these](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=isoinfo).
