From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: init at 2025.1
Date: Sun, 05 Jan 2025 23:20:57 +0000
Message-ID: <303865.rc1903359421@nixpkgs.nixlore.dev>
In-Reply-To: <303865.patch.c4017485fe05@nixpkgs.nixlore.dev>
References: <303865@nixpkgs.nixlore.dev> <303865.patch.c4017485fe05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303865#discussion_r1903359421
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +          res=''${f//App_}
> +          res=''${res//x32.png}
> +          install -Dm644 $f "$out/share/icons/hicolor/$res/apps/SourceGit.png"
> +      done
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      install -Dm644 build/resources/app/App.icns $out/Applications/SourceGit.app/Contents/Resources/App.icns
> +      sed "s/SOURCE_GIT_VERSION/${version}/g" build/resources/app/App.plist > $out/Applications/SourceGit.app/Contents/Info.plist

This will make the version very annoying to override. Would you mind using the `finalAttrs` pattern here such that we can override `version` and `src` and have the rest of the expression use the right values automatically?
