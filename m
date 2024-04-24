From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resticprofile: init at 0.27.0
Date: Wed, 24 Apr 2024 19:13:56 +0000
Message-ID: <306589.rc1578391557@nixpkgs.nixlore.dev>
In-Reply-To: <306589.rc1578338734@nixpkgs.nixlore.dev>
References: <306589@nixpkgs.nixlore.dev> <306589.rc1578338734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306589#discussion_r1578391557
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resticprofile/package.nix b/pkgs/by-name/re/resticprofile/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  preCheck = ''
> +    rm battery_test.go # fetches battery data
> +    rm update_test.go # uses network
> +    rm config/path_test.go # gets confused by build env

I found the actual reason
