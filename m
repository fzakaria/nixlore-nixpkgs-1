From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 16:37:03 +0000
Message-ID: <355785.rc1842557294@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1841994520@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1841994520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842557294
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/porn-vault.sh b/pkgs/by-name/po/porn-vault/porn-vault.sh

Unless write access is needed, couldn't we just change the working directory of the application, or even replace these paths in the source code?

Either way, if you want to run preparation tasks before executing the application, you can use `makeWrapper`/`wrapProgram`'s `--run` flag.

I'd recommend making your setup script a derivation using `pkgs.writeShellApplication` and then adding it to the wrapper in `postFixup` using `--run`
