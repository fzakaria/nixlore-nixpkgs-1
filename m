From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clean up cross bootstrapping, take 2
Date: Fri, 21 Jun 2024 22:25:31 +0000
Message-ID: <321525.rc1649473473@nixpkgs.nixlore.dev>
In-Reply-To: <321525.patch.5f134ec6cf66@nixpkgs.nixlore.dev>
References: <321525@nixpkgs.nixlore.dev> <321525.patch.5f134ec6cf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321525#discussion_r1649473473
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -10,15 +10,15 @@
>  , stdenvNoCC
>  , runtimeShell
>  , bintools ? null, libc ? null, coreutils ? null, gnugrep ? null
> -, netbsd ? null, netbsdCross ? null
> +, netbsd ? null

Not to be overzealous, but  that excess of `? null` is dangerous.
