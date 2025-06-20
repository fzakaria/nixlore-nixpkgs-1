From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencl-caps-viewer: init at 1.20
Date: Fri, 20 Jun 2025 12:25:07 +0000
Message-ID: <418314.rc2158842347@nixpkgs.nixlore.dev>
In-Reply-To: <418314.patch.3045fea7110e@nixpkgs.nixlore.dev>
References: <418314@nixpkgs.nixlore.dev> <418314.patch.3045fea7110e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418314#discussion_r2158842347
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-caps-viewer/package.nix b/pkgs/by-name/op/opencl-caps-viewer/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +      --replace 'target.path = /usr/bin' 'target.path = /bin/' \
> +      --replace 'desktop.path = /usr/share/applications' 'desktop.path = /share/applications' \
> +      --replace 'icon.path = /usr/share/icons/hicolor/256x256/apps/' 'icon.path = /share/icons/hicolor/256x256/apps/' \
> +      --replace 'else: unix:!android: target.path = /opt/$${TARGET}/bin' ""
> +
> +    # Fix binary path in desktop file
> +    substituteInPlace OpenCLCapsViewer.desktop \
> +      --replace 'Exec=/opt/OpenCLCapsViewer/bin/OpenCLCapsViewer' 'Exec=OpenCLCapsViewer'

Just `--replace` is deprecated (the build log should have a warning, too, if I'm not mistaken).

You can use `--replace-fail`, `--replace-warn` or `--replace-quiet` depending on how you'd want to deal with errors. In almost all cases, you'd want `--replace-fail`.

Docs here: https://nixos.org/manual/nixpkgs/unstable/#fun-substitute
