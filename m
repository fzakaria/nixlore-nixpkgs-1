From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 12:06:08 +0000
Message-ID: <355785.rc1842110062@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1841998164@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1841998164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842110062
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/porn-vault.sh b/pkgs/by-name/po/porn-vault/porn-vault.sh
> @@ -0,0 +1,7 @@
> +#!/bin/sh
> +cd $(mktemp -d)
> +for i in %out%/share/porn-vault/*; do

As I mentioned [in my other comment](https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842102289), PV expects to be run on the same workdir as it is stored, so you can’t just do “node $out/…” without cding into it because it will crash. But we can’t just cd into store, because PV also creates a tmp folder on your current workdir. So if you run it cding into store, it will fail due to the read-only filesystem.

That’s the reason making a tmp folder, linking stuff on it and cding into it is needed. 

As I mentioned on the other comment, an alternative would be symlinking $out/share/porn-vault/tmp to /tmp/porn-vault, and then just cding into store. That works and personally I prefer this approach, but is it actually allowed to symlink to something mutable from inside the store?
