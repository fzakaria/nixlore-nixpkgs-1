From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.home-assistant-chip-*: build from source
Date: Tue, 15 Oct 2024 23:36:24 +0000
Message-ID: <348149.rc1802130242@nixpkgs.nixlore.dev>
In-Reply-To: <348149.patch.1d1c704b2eec@nixpkgs.nixlore.dev>
References: <348149@nixpkgs.nixlore.dev> <348149.patch.1d1c704b2eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348149#discussion_r1802130242
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zap-chip/package.nix b/pkgs/by-name/za/zap-chip/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-ZFksGwKlXkz6XTs2QdalGB0hR16HfB69XQOFWI9X/KY=";
> +
> +  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +  env.CYPRESS_INSTALL_BINARY = "0";
> +
> +  patches = [

I think you can drop the patches, postPatch, postBuild, and postInstall and specify `npmPackFlags = [ "--ignore-scripts" ];`. I previously wrote this drv for zap-cli, which still seems to work on my machine (I verified it works when updating to the latest release and with electron_31-bin): https://github.com/leonm1/nixpkgs/commit/6f69610ac3165cd25589a9c5a1558a59b708a208#diff-5b2905be3ab5828ca4665c4faa017a439864a1459eddadd33ad87db2493bc77dR26
