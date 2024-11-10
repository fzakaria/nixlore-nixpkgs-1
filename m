From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starc: init at 0.7.5
Date: Sun, 10 Nov 2024 13:33:32 +0000
Message-ID: <354961.rc1835697264@nixpkgs.nixlore.dev>
In-Reply-To: <354961.rc1835653415@nixpkgs.nixlore.dev>
References: <354961@nixpkgs.nixlore.dev> <354961.rc1835653415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354961#discussion_r1835697264
X-GitHub-Login: pancaek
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

Since I'm also using `sed`'s "a" command for appending, is this actually any better? I suppose I could substituteInPlace and then append in another step, if you like. 
EDIT: done!
