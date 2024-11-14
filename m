From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 19:07:22 +0000
Message-ID: <355785.rc1842758965@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1841994520@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1841994520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842758965
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/porn-vault.sh b/pkgs/by-name/po/porn-vault/porn-vault.sh


> I'd recommend making your setup script a derivation using `pkgs.writeShellApplication` and then adding it to the wrapper in `postFixup` using `--run`

I don’t see how I’d add the script to the wrapper in postFixup, because the script is what’s being wrapped in there. PV doesn’t come with a binary, it’s opened through node. The launch script is launching PV via node, so if the launch script was a separate derivation there would be nothing to wrap it into.

> Either way, if you want to run preparation tasks before executing the application, you can use `makeWrapper`/`wrapProgram`'s `--run` flag.

Additionally, the reason the launch script is a separate file as opposed to being inside some phase of the derivation is that if it’s not a separate file Nix will try to substitute $i and $(mktemp) on buildtime, which breaks it.
