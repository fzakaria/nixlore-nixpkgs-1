From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 13:06:11 +0000
Message-ID: <355785.rc1842190644@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1841997371@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1841997371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842190644
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/porn-vault.sh b/pkgs/by-name/po/porn-vault/porn-vault.sh
> @@ -0,0 +1,7 @@
> +#!/bin/sh
> +cd $(mktemp -d)

Just thought about a different approach perhaps. If /tmp is actually not automatically cleared, and I can see why that’s a concern, we could name the tmp folders as "/tmp/porn-vault-$(mktemp -u)". Then every time the service starts it could clean up previous runs stuff, with "rm -rf /tmp/porn-vault-*" (pretty sure that will not try to follow the symlinks), before creating the new folder.

Would that be an acceptable approach? This way we’d still allow for PV to be ran separately from the module, but it’d clean up stuff.

Also, note that on the service I’m using systemd hardening with PrivateTmp = true;. Would the service still have access to its own /tmp of previous runs? Otherwise the above approach will probably be unnecessary, assuming that systemd deleted the previous PrivateTmp.
