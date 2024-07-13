From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nicstat: init at 0-unstable-2018-05-09
Date: Sat, 13 Jul 2024 00:44:10 +0000
Message-ID: <324417.rc1676586048@nixpkgs.nixlore.dev>
In-Reply-To: <324417.rc1664842869@nixpkgs.nixlore.dev>
References: <324417@nixpkgs.nixlore.dev> <324417.rc1664842869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324417#discussion_r1676586048
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nicstat/package.nix b/pkgs/by-name/ni/nicstat/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    install -d "$out/share/man/man1"
> +    install -m 644 nicstat.1 "$out/share/man/man1"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Ehr... nope. The word is _tolerated_, not _accepted_.

A not so short time ago we argued a lot about constraining the usage of `with` in Nixpkgs.
It was generally accepted a `with` embracing the meta set.

However, since the Pacman Version Incident, its acceptance is not clear anymore.

https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2016454242

I am more strict, and in order to avoid footguns, I push for the removal of `with` in scopes larger than one line.
