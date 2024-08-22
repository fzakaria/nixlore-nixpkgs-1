From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] viddy: 0.4.0 -> 1.0.1
Date: Thu, 22 Aug 2024 12:49:05 +0000
Message-ID: <336100.rc1726994226@nixpkgs.nixlore.dev>
In-Reply-To: <336100.patch.42e323cd7910@nixpkgs.nixlore.dev>
References: <336100@nixpkgs.nixlore.dev> <336100.patch.42e323cd7910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336100#discussion_r1726994226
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

```suggestion
  env.VERGEN_BUILD_DATE = "1970-01-01";
```
the date of build is always mocked because otherwise the package is not reproducible.
