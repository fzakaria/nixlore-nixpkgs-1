From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verapdf: init at 1.26.2
Date: Tue, 17 Sep 2024 11:35:09 +0000
Message-ID: <342508.rc1763077779@nixpkgs.nixlore.dev>
In-Reply-To: <342508.patch.1b3e72569335@nixpkgs.nixlore.dev>
References: <342508@nixpkgs.nixlore.dev> <342508.patch.1b3e72569335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342508#discussion_r1763077779
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verapdf/package.nix b/pkgs/by-name/ve/verapdf/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    stripJavaArchivesHook
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share
> +    install -Dm644 greenfield-apps/target/greenfield-apps-1.26.0.jar $out/share/verapdf.jar

It seems that the version in `greenfield-apps/target/greenfield-apps-1.26.0.jar` always ends with `.0`, irrespective of the actual patch version. To simplify future updates, it would be better to replace this with something like `greenfield-apps/target/greenfield-apps-${lib.versions.majorMinor version}.0.jar`.
