From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starc: init at 0.7.5
Date: Wed, 27 Nov 2024 22:07:16 +0000
Message-ID: <354961.rc1861290659@nixpkgs.nixlore.dev>
In-Reply-To: <354961.patch.693d698b1f91@nixpkgs.nixlore.dev>
References: <354961@nixpkgs.nixlore.dev> <354961.patch.693d698b1f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354961#discussion_r1861290659
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starc/package.nix b/pkgs/by-name/st/starc/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      --replace-fail "Icon=starc" "${''
> +        Icon=dev.storyapps.starc
> +        StartupWMClass=Story Architect''}"
> +
> +      cp -r ${appimageContents}/share/* $out/share/
> +
> +      makeWrapper ${starc-unwrapped}/bin/starc $out/bin/starc \
> +        --unset QT_PLUGIN_PATH

This will technically be a double wrapper (starc -> starc-unwrapped -> bwrap of appimage), but I don't think it really matters here.
