From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: init at 0.12.2
Date: Sun, 09 Jun 2024 00:03:30 +0000
Message-ID: <318101.rc1632135298@nixpkgs.nixlore.dev>
In-Reply-To: <318101.patch.6ae604462f79@nixpkgs.nixlore.dev>
References: <318101@nixpkgs.nixlore.dev> <318101.patch.6ae604462f79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318101#discussion_r1632135298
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

the UI doesn't render correctly on Linux with an Nvidia card. you have to make a wrapper script and disable the WebKit composting mode.

```suggestion

  # WEBKIT_DISABLE_COMPOSITING_MODE essential in NVIDIA + compositor https://github.com/NixOS/nixpkgs/issues/212064#issuecomment-1400202079
  postFixup = ''
    wrapProgram "$out/bin/gitbulter" \
      --set WEBKIT_DISABLE_COMPOSITING_MODE 1
  '';

```

refer to: https://github.com/NixOS/nixpkgs/issues/312996#issuecomment-2155376271
