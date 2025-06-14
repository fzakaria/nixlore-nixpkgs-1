From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] undmg-hdiutil: init
Date: Sat, 14 Jun 2025 19:37:00 +0000
Message-ID: <416666.rc2147231867@nixpkgs.nixlore.dev>
In-Reply-To: <416666.rc2146978506@nixpkgs.nixlore.dev>
References: <416666@nixpkgs.nixlore.dev> <416666.rc2146978506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416666#discussion_r2147231867
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
> @@ -30,24 +29,5 @@ stdenv.mkDerivation {
>    # LM Studio ships Scripts inside the App Bundle, which may be messed up by standard fixups
>    dontFixup = true;
>  
> -  # undmg doesn't support APFS and 7zz does break the xattr. Took that approach from https://github.com/NixOS/nixpkgs/blob/a3c6ed7ad2649c1a55ffd94f7747e3176053b833/pkgs/by-name/in/insomnia/package.nix#L52

The Nix store does not support xattrs so I don't think workarounds to keep them are a good idea. They will fundamentally break in cached NARs etc. That would need fixing on the Nix end.
