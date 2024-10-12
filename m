From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limo: init at 1.0.8.2; libloot: init at 0.24.1
Date: Sat, 12 Oct 2024 18:27:01 +0000
Message-ID: <342877.rc1797748188@nixpkgs.nixlore.dev>
In-Reply-To: <342877.rc1796280792@nixpkgs.nixlore.dev>
References: <342877@nixpkgs.nixlore.dev> <342877.rc1796280792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342877#discussion_r1797748188
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    (lib.cmakeFeature "LIBUNRAR_INCLUDE_DIR" "${lib.getDev unrar}/include/unrar")
> +    (lib.cmakeFeature "LIBUNRAR_PATH" "unrar")
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 ../flatpak/io.github.limo_app.limo.png -t $out/share/icons/hicolor/512x512/apps
> +    install -Dm644 ../flatpak/io.github.limo_app.limo.desktop -t $out/share/applications
> +  '';

`steam_app_configs` seems to be a set of default configs for well-known steam games.

My interpretation of
```cpp
sfs::path config_path(is_flatpak_ ? "/app/share/steam_app_configs" : "steam_app_configs");
```
 is that the app tries to use a relative path when it is not a flatpak bulid.

I think we'll need some patches (ideally upstream) before we can properly install them to `$out/share`?

Not sure how best to tell if it is working, but I don't think this should block initially adding the package.

---

For the icons specifically, they seem to be referenced by this stylesheet https://github.com/limo-app/limo/blob/13ab60d2ae676c3529807ba65417f9fa84b3dc33/src/ui/tagcheckbox.h#L24-L43 and also by the [icons resource file](https://github.com/limo-app/limo/blob/13ab60d2ae676c3529807ba65417f9fa84b3dc33/resources/icons.qrc#L4). The resource file is a CMake source, however I don't think the icons are...

Adding them with this patch didn't seem to help though:

Patch
```diff
diff --git a/CMakeLists.txt b/CMakeLists.txt
index 1c6d35e..4d6a0dd 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -53,6 +53,9 @@ endif()

 set(PROJECT_SOURCES
         resources/icons.qrc
+        resources/logo.png
+        resources/filter_accept.svg
+        resources/filter_reject.svg
         src/core/addmodinfo.h
         src/core/appinfo.h
         src/core/autotag.cpp
```
Again, while it'd be nice to have the icons working, I don't think it should block this initial PR.

cc @limo-app in case the upstream author has any insights.
