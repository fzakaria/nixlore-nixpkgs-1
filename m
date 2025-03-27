From: "pvvdev" <pvvdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/octoprint: add package option
Date: Thu, 27 Mar 2025 18:51:33 +0000
Message-ID: <393772.rc2017441603@nixpkgs.nixlore.dev>
In-Reply-To: <393772.patch.74f94b0a3e8c@nixpkgs.nixlore.dev>
References: <393772@nixpkgs.nixlore.dev> <393772.patch.74f94b0a3e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393772#discussion_r2017441603
X-GitHub-Login: pvvdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/octoprint.nix b/nixos/modules/services/misc/octoprint.nix
> @@ -20,7 +20,7 @@ let
>  
>    pluginsEnv = package.python.withPackages (ps: [ ps.octoprint ] ++ (cfg.plugins ps));
>  
> -  package = pkgs.octoprint;

Seems like the only place `package` is referred to in the entire file, is in `pluginsEnv` above. You can probably just merge these together and write `pluginsEnv = cfg.package.python....`
