From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-packager: Init at 0.11.5
Date: Sun, 13 Jul 2025 09:57:53 +0000
Message-ID: <424732.rc2203282864@nixpkgs.nixlore.dev>
In-Reply-To: <424732.patch.5af682ffd9c4@nixpkgs.nixlore.dev>
References: <424732@nixpkgs.nixlore.dev> <424732.patch.5af682ffd9c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424732#discussion_r2203282864
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-packager/package.nix b/pkgs/by-name/ca/cargo-packager/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildInputs = [
> +    libsoup_3
> +    glib
> +    gtk3
> +    webkitgtk_4_1
> +    xdotool
> +  ];
> +

And this recipe needs a customized update script, as the upstream seems to tag two different lineages (Rust and JS, i guess?)
```suggestion

  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version-regex" "cargo-packager-v(.*)" ];
  };
```
(and format after applying, I just typed it from my head)
