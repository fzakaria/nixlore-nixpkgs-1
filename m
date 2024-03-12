From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tana: init at 1.0.15
Date: Tue, 12 Mar 2024 14:01:54 +0000
Message-ID: <292527.rc1521524588@nixpkgs.nixlore.dev>
In-Reply-To: <292527.rc1511902065@nixpkgs.nixlore.dev>
References: <292527@nixpkgs.nixlore.dev> <292527.rc1511902065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292527#discussion_r1521524588
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  # Needed for Zygote
> +  runtimeDependencies = [
> +    systemd
> +  ];
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +

you can remove both of them and nothing will break. i think the default configure looks for ./configure and build looks for a makefile and if there isn't one, then they don't do anything. so disabling them is not required.
