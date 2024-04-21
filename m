From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jedit: 5.2.0 -> 5.6.0-unstable-2023-11-19, adopt and rewrite
Date: Sun, 21 Apr 2024 19:35:15 +0000
Message-ID: <297255.rc1573894668@nixpkgs.nixlore.dev>
In-Reply-To: <297255.rc1573887671@nixpkgs.nixlore.dev>
References: <297255@nixpkgs.nixlore.dev> <297255.rc1573887671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297255#discussion_r1573894668
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jedit/default.nix b/pkgs/applications/editors/jedit/default.nix
> @@ -1,63 +1,97 @@
> [...]
>      mkdir -p $out/share/jEdit
>      cp -r build/jedit.jar doc icons keymaps macros modes startup $out/share/jEdit
>  
> -    sed -i "s|Icon=.*|Icon=$out/share/jEdit/icons/jedit-icon48.png|g" package-files/linux/deb/jedit.desktop
> -    mkdir -p $out/share/applications
> -    mv package-files/linux/deb/jedit.desktop $out/share/applications/jedit.desktop
> +    install -Dm644 package-files/linux/deb/jedit.desktop -t $out/share/applications
> +    sed -i "s|Icon=.*|Icon=$out/share/jEdit/icons/jedit-icon48.png|g" $out/share/applications/jedit.desktop

Did some more `sed` based replacements, should be fine now.
