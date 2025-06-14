From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] undmg-hdiutil: init
Date: Sat, 14 Jun 2025 14:54:49 +0000
Message-ID: <416666.rc2146978506@nixpkgs.nixlore.dev>
In-Reply-To: <416666.patch.f520926f18a3@nixpkgs.nixlore.dev>
References: <416666@nixpkgs.nixlore.dev> <416666.patch.f520926f18a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416666#discussion_r2146978506
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
> @@ -30,24 +29,5 @@ stdenv.mkDerivation {
>    # LM Studio ships Scripts inside the App Bundle, which may be messed up by standard fixups
>    dontFixup = true;
>  
> -  # undmg doesn't support APFS and 7zz does break the xattr. Took that approach from https://github.com/NixOS/nixpkgs/blob/a3c6ed7ad2649c1a55ffd94f7747e3176053b833/pkgs/by-name/in/insomnia/package.nix#L52

@wegank We should probably avoid 7zz because of this.  Also we can't cross compile to darwin anyway so this shouldn't make things worse.
