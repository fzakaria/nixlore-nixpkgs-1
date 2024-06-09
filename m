From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: init at 0.12.2
Date: Sun, 09 Jun 2024 10:39:38 +0000
Message-ID: <318101.rc1632231730@nixpkgs.nixlore.dev>
In-Reply-To: <318101.rc1632135298@nixpkgs.nixlore.dev>
References: <318101@nixpkgs.nixlore.dev> <318101.rc1632135298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318101#discussion_r1632231730
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +        --set-key="Keywords" --set-value="git;" \
> +        --set-key="StartupWMClass" --set-value="GitButler" \
> +        $out/share/applications/git-butler.desktop
> +    ''
> +    + ''
> +      runHook postInstall
> +    '';
> +

>  unless it's very common

i have GTX 1660 TI with 535.154.05 drivers, and it has happened to me with every tauri app i tried with nix 'till now, including this one.
 
> i don't think we should be adding this workaround to each and every tauri and/or webkitgtk app - `modrinth-app` for example does fine without this, along with `cinny`. it'd be much better left to individual configurations where these bugs actually occur

the problem is that the error messages are pretty (generic), actually, it doesn't even give an error is just spamming the `stdout` with `AcceleratedSurfaceDMABuf was unable to construct a complete framebuffer` and you have to do some search to figure out what this means and how to fix it, I have no problem to do this with other imperative package managers, but with Nix, I expect to things to just work so I can use them real fast with `nix run`, `nix shell` to get the job done without all this hassle
