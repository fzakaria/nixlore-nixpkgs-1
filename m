From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add openssl as explicit buildInput
Date: Thu, 02 Jan 2025 22:39:03 +0000
Message-ID: <370076.rc1901322139@nixpkgs.nixlore.dev>
In-Reply-To: <370076.rc1901319362@nixpkgs.nixlore.dev>
References: <370076@nixpkgs.nixlore.dev> <370076.rc1901319362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370076#discussion_r1901322139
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

see the comment below, sorry my internet was down, so the comment i wanted to add, did take some time :slightly_smiling_face: 

edit: tho if we want to keep it as assertion, i can still add it.
