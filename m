From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpv-discord: init at 1.6.1
Date: Wed, 21 Aug 2024 12:00:09 +0000
Message-ID: <336301.rc1724929487@nixpkgs.nixlore.dev>
In-Reply-To: <336301.patch.75498d7bde66@nixpkgs.nixlore.dev>
References: <336301@nixpkgs.nixlore.dev> <336301.patch.75498d7bde66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336301#discussion_r1724929487
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-discord.nix b/pkgs/applications/video/mpv/scripts/mpv-discord.nix
> @@ -0,0 +1,45 @@
> [...]
> +  inherit version src;
> +
> +  scriptPath = "scripts/discord.lua";
> +
> +  postInstall = ''
> +    substituteInPlace $out/share/mpv/scripts/discord.lua \
> +      --replace-fail 'binary_path = ""' 'binary_path = "${core}/bin/mpv-discord"' \
> +      --replace-warn 'version = "1.4.1"' 'version = "${version}"'

```suggestion
      --replace-fail 'version = "1.4.1"' 'version = "${version}"'
```
