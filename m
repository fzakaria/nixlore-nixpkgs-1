From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limo: init at 1.0.8.2; libloot: init at 0.24.1
Date: Wed, 13 Nov 2024 21:21:12 +0000
Message-ID: <342877.rc1841180835@nixpkgs.nixlore.dev>
In-Reply-To: <342877.rc1796280792@nixpkgs.nixlore.dev>
References: <342877@nixpkgs.nixlore.dev> <342877.rc1796280792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342877#discussion_r1841180835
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

Just to check back in, the latest revision of this PR (using 1.0.8.2) is still having issues with most icons.

I did note that _some_ icons are working (such as the file browser icon):

Screenshot

![image](https://github.com/user-attachments/assets/bf85f752-51cb-4714-970e-51a24897d39a)

I wonder if this warning is at all related? :thinking:
```
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
```
Running with `QT_QPA_PLATFORM=wayland` does get subtly different behaviour, e.g. the window is drawn with a CSD titlebar complete with limo logo. However The other missing icons still seem to be missing...

Screenshot with QT_QPA_PLATFORM

![image](https://github.com/user-attachments/assets/eca7a6af-13f9-44eb-9341-11511eff2ae0)

I still think it is best to get _something_ merged and then iterate on the problem with future PRs in nixpkgs and/or upstream.
