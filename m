From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sweethome3d: add darwin support
Date: Tue, 04 Feb 2025 12:56:03 +0000
Message-ID: <375760.rc1941114929@nixpkgs.nixlore.dev>
In-Reply-To: <375760.patch.8cf2863ab8df@nixpkgs.nixlore.dev>
References: <375760@nixpkgs.nixlore.dev> <375760.patch.8cf2863ab8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375760#discussion_r1941114929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/linux.nix b/pkgs/applications/misc/sweethome3d/linux.nix
> @@ -0,0 +1,132 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp install/SweetHome3D-${finalAttrs.version}.jar $out/share/java/.
> +
> +    ${installIcons finalAttrs.pname icons}
> +
> +    cp "${finalAttrs.sweethome3dItem}/share/applications/"* $out/share/applications

```suggestion
```
we have a helper for that https://github.com/NixOS/nixpkgs/blob/e6914ee14cc9ef2221e9ac323c59cab1ae029684/doc/build-helpers/trivial-build-helpers.chapter.md#usage-2-of-makedesktopitem
