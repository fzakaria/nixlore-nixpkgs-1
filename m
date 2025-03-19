From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _1password-gui: Allow Linux and Darwin versions to move separately
Date: Wed, 19 Mar 2025 18:17:43 +0000
Message-ID: <390872.rc2003977265@nixpkgs.nixlore.dev>
In-Reply-To: <390872.patch.44914137eb58@nixpkgs.nixlore.dev>
References: <390872@nixpkgs.nixlore.dev> <390872.patch.44914137eb58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390872#discussion_r2003977265
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
> @@ -12,7 +12,8 @@ let
>    pname = "1password";
>  
>    versions = builtins.fromJSON (builtins.readFile ./versions.json);
> -  inherit (versions.${channel} or (throw "unknown channel ${channel}")) version;
> +  hostOs = if stdenv.hostPlatform.isLinux then "linux" else "darwin";

Uhm. Should I use `targetPlatform` here instead?
