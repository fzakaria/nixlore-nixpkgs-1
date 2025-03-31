From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haven: init at 1.0.5
Date: Mon, 31 Mar 2025 16:10:47 +0000
Message-ID: <383897.rc2021341209@nixpkgs.nixlore.dev>
In-Reply-To: <383897.rc2018558222@nixpkgs.nixlore.dev>
References: <383897@nixpkgs.nixlore.dev> <383897.rc2018558222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383897#discussion_r2021341209
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/haven.nix b/nixos/modules/services/web-apps/haven.nix
> @@ -0,0 +1,246 @@
> +{
> +  config,
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +let
> +  defaultConfig = {

Thanks! I wasn't aware about point 2. As you've correctly noted, adding an out-of-tree parser is not an option within nixpkgs either, I'm afraid. 

I think another option would be: Specify `EnvironmentFile=` twice (which is supported as per [systemd.exec](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#EnvironmentFile=)), once with the default configuration file from the package, and once (subsequently) with the user's extra / new configuration. As long as systemd guarantees deterministic order / precedence of these files.
