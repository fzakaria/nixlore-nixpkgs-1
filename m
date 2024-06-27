From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-staging: refactor
Date: Thu, 27 Jun 2024 14:44:50 +0000
Message-ID: <322653.rc1657272663@nixpkgs.nixlore.dev>
In-Reply-To: <322653.rc1657132545@nixpkgs.nixlore.dev>
References: <322653@nixpkgs.nixlore.dev> <322653.rc1657132545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322653#discussion_r1657272663
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -89,29 +90,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    postInstall = ''
>      install -Dm644 $src/contrib/linux/dosbox-staging.desktop $out/share/applications/
>    '';
>  
> +  # Rename binary, add a wrapper, and copy manual to avoid conflict with
> +  # original dosbox. Doing it this way allows us to work with frontends and
> +  # launchers that expect the binary to be named dosbox, but get out of the way
> +  # of vanilla dosbox if the user desires to install that as well.

I don't like Bash comments.

Roughly speaking, Nix is the high level lang, while Bash is assembly.
Bash comments should be restricted to Bash specificities.
Since this comment is about a decision about installation, it should be on a higher level.

Also, since this is a string that will be passed to the "assembler", Nix will rebuild this if the comment is modified. However, the inferior Bash process will happily ignore the comment.

And we end with a strange situation where the superior process requires an unneeded rebuild to the inferior one!
