From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add openssl as explicit buildInput
Date: Thu, 02 Jan 2025 22:49:21 +0000
Message-ID: <370076.rc1901331169@nixpkgs.nixlore.dev>
In-Reply-To: <370076.rc1901319362@nixpkgs.nixlore.dev>
References: <370076@nixpkgs.nixlore.dev> <370076.rc1901319362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370076#discussion_r1901331169
X-GitHub-Login: Shawn8901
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

> Are withGcrypt = true and withOpenssl = true compatible?

explicit yes and that combination was & is the default, as that was also already possible on the old setup (`withFido2` did include openssl and `withResolved` enabled gcrypt, which are both active on default)
