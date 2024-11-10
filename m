From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starc: init at 0.7.5
Date: Sun, 10 Nov 2024 10:40:38 +0000
Message-ID: <354961.rc1835653415@nixpkgs.nixlore.dev>
In-Reply-To: <354961@nixpkgs.nixlore.dev>
References: <354961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354961#discussion_r1835653415
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/story-architect/package.nix b/pkgs/by-name/st/story-architect/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +      starc-unwrapped = appimageTools.wrapType2 { inherit (finalAttrs) pname version src; };
> +    in
> +    ''
> +      runHook preInstall
> +
> +      # Fixup desktop item icons
> +      install -D ${appimageContents}/starc.desktop -t $out/share/applications/
> +      sed -i -e 's:Icon=starc:Icon=dev.storyapps.starc:' \

Could `substituteInPlace` be used here instead of `sed`?
