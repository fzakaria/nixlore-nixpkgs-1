From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] viddy: 0.4.0 -> 1.0.1
Date: Fri, 23 Aug 2024 21:54:59 +0000
Message-ID: <336100.rc1729551563@nixpkgs.nixlore.dev>
In-Reply-To: <336100.rc1726994226@nixpkgs.nixlore.dev>
References: <336100@nixpkgs.nixlore.dev> <336100.rc1726994226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336100#discussion_r1729551563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/viddy/default.nix b/pkgs/tools/misc/viddy/default.nix
> @@ -1,30 +1,39 @@
> [...]
> -    "-w"
> -    "-X"
> -    "main.version=${version}"
> -  ];
> +  # requires nightly features
> +  env.RUSTC_BOOTSTRAP = 1;
> +
> +  env.VERGEN_BUILD_DATE = "2024-08-22"; # managed via the update script

But that means we need to update it with every update and possible build it into a custom update script. IMO not worth the time and effort and we can just mock it with a value to make our lives easy and things straight forward.
