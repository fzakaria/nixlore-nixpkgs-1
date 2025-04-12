From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone-ui: init at 1.0.4
Date: Sat, 12 Apr 2025 19:53:31 +0000
Message-ID: <397879.rc2040729872@nixpkgs.nixlore.dev>
In-Reply-To: <397879.patch.ab0699e79f08@nixpkgs.nixlore.dev>
References: <397879@nixpkgs.nixlore.dev> <397879.patch.ab0699e79f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397879#discussion_r2040729872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rclone-ui/package.nix b/pkgs/by-name/rc/rclone-ui/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    libsoup_2_4
> +    webkitgtk_4_1
> +    glib-networking
> +    libappindicator
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/rclone-ui \

The program is now wrapped three times.

```
rclone-ui                    .rclone-ui-wrapped           .rclone-ui-wrapped_          ..rclone-ui-wrapped-wrapped
```

please see https://github.com/NixOS/nixpkgs/blob/b799b8e7d816221336cf4d320cb382d22b5b7c44/doc/languages-frameworks/gnome.section.md#when-using-wrapgapps-hook-with-special-derivers-or-hooks-you-can-end-up-with-double-wrapped-binaries-ssec-gnome-common-issues-double-wrapped
