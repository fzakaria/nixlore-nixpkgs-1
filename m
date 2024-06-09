From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: init at 0.12.2
Date: Sun, 09 Jun 2024 02:20:21 +0000
Message-ID: <318101.rc1632150188@nixpkgs.nixlore.dev>
In-Reply-To: <318101.rc1632135298@nixpkgs.nixlore.dev>
References: <318101@nixpkgs.nixlore.dev> <318101.rc1632135298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318101#discussion_r1632150188
X-GitHub-Login: getchoo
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

i have actually only tested this myself on nixos and nvidia, so i'm pretty surprised to see others having issues with this

unless it's very common, i don't think we should be adding this workaround to each and every tauri and/or webkitgtk app - `modrinth-app` for example does fine without this, along with `cinny`. it'd be much better left to individual configurations where these bugs actually occur
