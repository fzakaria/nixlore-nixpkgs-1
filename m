From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump signal export to 3.2.2
Date: Sat, 02 Nov 2024 19:31:29 +0000
Message-ID: <353086.rc1826717294@nixpkgs.nixlore.dev>
In-Reply-To: <353086.patch.1bae375e38b8@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev> <353086.patch.1bae375e38b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086#discussion_r1826717294
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-export/package.nix b/pkgs/by-name/si/signal-export/package.nix
> @@ -25,6 +26,8 @@ python3.pkgs.buildPythonApplication rec {
>      emoji
>      markdown
>      pysqlcipher3

I believe this is the wrong package: The unmaintained https://github.com/rigglemania/pysqlcipher3/.

The package wants "sqlcipher3-wheels", which lives at https://github.com/laggykiller/sqlcipher3 according to pypi and is itself a fork of https://github.com/coleifer/sqlcipher3 and seems to mainly add a workflow to build wheels and do some openssl-shenanigans. 

I suggest we try to package https://github.com/coleifer/sqlcipher3 directly and patch signal-export to use "sqlcipher3" instead of "sqlcipher3-wheels". I can do that but it might take me a few days.
