From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-staging: refactor
Date: Thu, 27 Jun 2024 13:21:53 +0000
Message-ID: <322653.rc1657132545@nixpkgs.nixlore.dev>
In-Reply-To: <322653.patch.b6ca9759409a@nixpkgs.nixlore.dev>
References: <322653@nixpkgs.nixlore.dev> <322653.patch.b6ca9759409a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322653#discussion_r1657132545
X-GitHub-Login: superherointj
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

```suggestion
  # Rename binary, add a wrapper, and copy manual to avoid conflict with
  # original dosbox. Doing it this way allows us to work with frontends and
  # launchers that expect the binary to be named dosbox, but get out of the way
  # of vanilla dosbox if the user desires to install that as well.
```

I've received reverse feedback on this from some other commiter. Maybe @SuperSandro2000 ? (It's hard to remember the source, I remember the issue.)

Like, the comment should be inside the phase because it's a bash comment.
