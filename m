From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coulomb: init at 0.6.1
Date: Thu, 15 May 2025 11:14:48 +0000
Message-ID: <406870.rc2090931170@nixpkgs.nixlore.dev>
In-Reply-To: <406870.patch.690123f7bcc5@nixpkgs.nixlore.dev>
References: <406870@nixpkgs.nixlore.dev> <406870.patch.690123f7bcc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406870#discussion_r2090931170
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coulomb/package.nix b/pkgs/by-name/co/coulomb/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
> +    --set GI_TYPELIB_PATH "${
> +      lib.concatStringsSep ":" [
> +        "${libadwaita.dev}/lib/girepository-1.0"
> +        "${gtk4.dev}/lib/girepository-1.0"
> +        "${glib.dev}/lib/girepository-1.0"
> +      ]
> +    }"

```suggestion
    stripJavaArchivesHook
    wrapGAppsHook4
  ];

  buildInputs = [
    gtk4
    libadwaita
    glib
    pango
    gdk-pixbuf
    atk
    cairo
  ];

  mitmCache = gradle.fetchDeps {
    inherit (finalAttrs) pname;
    data = ./deps.json;
  };

  gradleFlags = [ "-Dfile.encoding=utf-8" ];

  dontWrapGApps = true

  doCheck = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out/{bin,share/coulomb,lib-jna}
    cp app/build/libs/app-all.jar $out/share/coulomb/

    makeWrapper ${jdk21_headless}/bin/java $out/bin/coulomb \
    --add-flags "-Djava.library.path=${lib.makeLibraryPath finalAttrs.buildInputs}" \
    --add-flags "-jar $out/share/coulomb/app-all.jar" \
    --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
    ''${gappsWrapperArgs[@]}
```
