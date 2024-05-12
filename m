From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 07:14:14 +0000
Message-ID: <305538.rc1597568707@nixpkgs.nixlore.dev>
In-Reply-To: <305538.patch.7a020d9dc330@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.patch.7a020d9dc330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597568707
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus-imapd/package.nix b/pkgs/by-name/cy/cyrus-imapd/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +    patchShebangs cunit/*.pl
> +    patchShebangs imap/promdatagen
> +    patchShebangs tools/*
> +
> +    echo ${finalAttrs.version} > VERSION
> +
> +    substituteInPlace cunit/command.testc \
> +      --replace-fail /usr/bin/touch ${coreutils}/bin/touch \

`${lib.getExe' coreutils "touch"}`, same goes for `echo` and `tr`
