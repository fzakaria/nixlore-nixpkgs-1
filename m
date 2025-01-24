From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.twitch-chat: init at 0-unstable-2024-06-23
Date: Fri, 24 Jan 2025 00:03:54 +0000
Message-ID: <368422.rc1927901715@nixpkgs.nixlore.dev>
In-Reply-To: <368422.patch.15a39f131891@nixpkgs.nixlore.dev>
References: <368422@nixpkgs.nixlore.dev> <368422.patch.15a39f131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368422#discussion_r1927901715
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/twitch-chat.nix b/pkgs/applications/video/mpv/scripts/twitch-chat.nix
> @@ -0,0 +1,40 @@
> [...]
> +  passthru.extraWrapperArgs = [
> +    "--prefix"
> +    "PATH"
> +    ":"
> +    (lib.makeBinPath [ curl ])
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
  passthru.updateScript = nix-update-script { 
    extraArgs = [ "--version=branch" ];
  };
```
