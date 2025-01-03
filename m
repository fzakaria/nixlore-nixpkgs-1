From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add openssl as explicit buildInput
Date: Fri, 03 Jan 2025 17:16:08 +0000
Message-ID: <370076.rc1901996647@nixpkgs.nixlore.dev>
In-Reply-To: <370076.rc1901319362@nixpkgs.nixlore.dev>
References: <370076@nixpkgs.nixlore.dev> <370076.rc1901319362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370076#discussion_r1901996647
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -178,13 +181,17 @@ assert withImportd -> withCompression;
> [...]
> +assert withImportd -> (withGcrypt || withOpenSSL);
>  assert withUkify -> (withEfi && withBootloader);
>  assert withRepart -> withCryptsetup;
>  assert withBootloader -> withEfi;
>  
>  let
>    wantCurl = withRemote || withImportd;
> -  wantGcrypt = withResolved || withImportd;

If it can build without it, I think it's fine to leave it out. Assertions are added to make it easier to debug build failures (rather than attempt to build and have the user dig through the logs to find out their options aren't compatible).
