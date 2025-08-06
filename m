From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 19:46:57 +0000
Message-ID: <380691.rc2258120647@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc2258092495@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc2258092495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2258120647
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2745,8 +2751,12 @@ in
> [...]
> -    # Attempt rpc socket connection
> -    nvimSkipModules = "client.client";
> +    nvimSkipModules = [
> +      # Attempt rpc socket connection
> +      "client.client"
> +      "server.server"
> +      "unception"
> +    ];

That's darwin specific
