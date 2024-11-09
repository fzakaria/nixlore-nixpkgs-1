From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zepp-simulator: init at 2.0.2
Date: Sat, 09 Nov 2024 11:40:14 +0000
Message-ID: <346379.rc1835345441@nixpkgs.nixlore.dev>
In-Reply-To: <346379.rc1835342760@nixpkgs.nixlore.dev>
References: <346379@nixpkgs.nixlore.dev> <346379.rc1835342760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346379#discussion_r1835345441
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zepp-simulator/package.nix b/pkgs/by-name/ze/zepp-simulator/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +    # Create output file strucure
> +    mkdir -p $out/{bin,opt,share}
> +    cp -r opt/simulator $out/opt
> +    cp -r usr/share/icons $out/share
> +
> +    # Remove unnecessary files
> +    rm -rf \
> +      $out/usr/share/applications/simulator.desktop \

Also the upstream desktop file has a couple of other issues, the `MimeTypes` contains duplicate entries and doesn't specify the category/startupwmclass properly
