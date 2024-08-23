From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] viddy: 0.4.0 -> 1.0.1
Date: Fri, 23 Aug 2024 22:34:27 +0000
Message-ID: <336100.rc1729575036@nixpkgs.nixlore.dev>
In-Reply-To: <336100.rc1726994226@nixpkgs.nixlore.dev>
References: <336100@nixpkgs.nixlore.dev> <336100.rc1726994226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336100#discussion_r1729575036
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

Personally, I don't consider this to be a maintenance burden. Not only does the update script already take care of this, but it's trivial to get the build date if I were to update the package manually.

So, if this doesn't hurt reproducibility and the package maintainers are willing to keep it updated, I don't see why not.

That said, we should consider how this mocked value might cause confusion for users and upstream maintainers and how this change can improve bug reporting.
