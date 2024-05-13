From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jailer: init at 16.1.4
Date: Mon, 13 May 2024 16:56:50 +0000
Message-ID: <311371.rc1598779259@nixpkgs.nixlore.dev>
In-Reply-To: <311371.patch.da485837092c@nixpkgs.nixlore.dev>
References: <311371@nixpkgs.nixlore.dev> <311371.patch.da485837092c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311371#discussion_r1598779259
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jailer/package.nix b/pkgs/by-name/ja/jailer/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  nativeBuildInputs = [ ant jdk stripJavaArchivesHook makeWrapper wrapGAppsHook4 copyDesktopItems ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 jailer.jar $out/share/java/jailer.jar
> +    install -Dm644 jailer-engine-16.1.4.jar $out/share/java/

Are you sure this is not versioned?
```suggestion
    install -Dm644 jailer-engine-${finalAttrs.version}.jar $out/share/java/
```
