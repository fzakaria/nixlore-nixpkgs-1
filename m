From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] viddy: 0.4.0 -> 1.0.1
Date: Thu, 22 Aug 2024 13:42:41 +0000
Message-ID: <336100.rc1727087226@nixpkgs.nixlore.dev>
In-Reply-To: <336100.rc1726994226@nixpkgs.nixlore.dev>
References: <336100@nixpkgs.nixlore.dev> <336100.rc1726994226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336100#discussion_r1727087226
X-GitHub-Login: eljamm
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

Yazi uses `VERGEN_BUILD_DATE` to for [printing the build version](https://github.com/search?q=repo%3Asxyazi%2Fyazi%20VERGEN_BUILD_DATE&type=code) when invoking `--version` and it does not affect reproducibility.

Checking [viddy's source code](https://github.com/search?q=repo%3Asachaos%2Fviddy%20VERGEN_BUILD_DATE&type=code), this seems to be used in a similar manner, so I don't think it's an issue here.
