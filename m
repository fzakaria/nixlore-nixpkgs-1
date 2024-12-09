From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multipass: 1.14.0 -> 1.15.0
Date: Mon, 09 Dec 2024 23:21:13 +0000
Message-ID: <363626.rc1876898834@nixpkgs.nixlore.dev>
In-Reply-To: <363626.rc1876852718@nixpkgs.nixlore.dev>
References: <363626@nixpkgs.nixlore.dev> <363626.rc1876852718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363626#discussion_r1876898834
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multipass/multipassd.nix b/pkgs/by-name/mu/multipass/multipassd.nix
> @@ -1,62 +1,48 @@
> [...]
> -    leaveDotGit = true;
> -    postFetch = ''
> -      # Workaround for https://github.com/NixOS/nixpkgs/issues/8567
> -      cd $out
> -      rm -rf .git
> -    '';
> -  };
> +  inherit version meta;

Should be fine like this, afaik meta.position only changes when there's an explicit attribute, so only if that meta attrset has it would it change.
