From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bemoji: init at 0.3.0
Date: Wed, 18 Oct 2023 14:53:49 +0000
Message-ID: <261852.rc1364028537@nixpkgs.nixlore.dev>
In-Reply-To: <261852.r1685314568@nixpkgs.nixlore.dev>
References: <261852@nixpkgs.nixlore.dev> <261852.r1685314568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261852#discussion_r1364028537
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bemoji/default.nix b/pkgs/applications/misc/bemoji/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  strictDeps = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    chmod +x bemoji
> +    install -D bemoji $out/bin/bemoji

Install sets the executable bit by default, no need for `chmod`. Even if it didn't, if you're using `install` just use the `-m` flag to set the required bits.
