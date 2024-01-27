From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doge: 3.6.0 -> 3.7.0
Date: Sat, 27 Jan 2024 01:39:27 +0000
Message-ID: <284141.rc1468274077@nixpkgs.nixlore.dev>
In-Reply-To: <284141.patch.27656b614fde@nixpkgs.nixlore.dev>
References: <284141@nixpkgs.nixlore.dev> <284141.patch.27656b614fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284141#discussion_r1468274077
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doge/package.nix b/pkgs/by-name/do/doge/package.nix
> @@ -6,22 +6,18 @@
> [...]
> -    # https://github.com/Olivia5k/doge/pull/66, adds a small doge
> -    (fetchpatch {
> -      url = "https://github.com/Olivia5k/doge/commit/14e3ccc0a3f1e91862492e20a34d008768a34039.patch";
> -      hash = "sha256-3F+7F9RuoiVWoN+69T7tM871AXX1IQbHqFxD+S3TjxQ=";
> -    })
> -  ];
> +  pyproject = true;
> +  propagatedNativeBuildInputs = [python3Packages.setuptools];

why is this not `nativeBuildInputs` ?
