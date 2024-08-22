From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] viddy: 0.4.0 -> 1.0.1
Date: Thu, 22 Aug 2024 12:57:14 +0000
Message-ID: <336100.rc1727007672@nixpkgs.nixlore.dev>
In-Reply-To: <336100.rc1726994226@nixpkgs.nixlore.dev>
References: <336100@nixpkgs.nixlore.dev> <336100.rc1726994226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336100#discussion_r1727007672
X-GitHub-Login: phanirithvij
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

yazi does this https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ya/yazi-unwrapped/package.nix#L27 and https://github.com/NixOS/nixpkgs/commit/7a7956ea7940c1bddf749a6dcb14064f804557eb#diff-6098c2559a1edf8fa9c0e92d7c8aa466fdbefaa122c761540efdca99b6be0eabR36, cc @eljamm
