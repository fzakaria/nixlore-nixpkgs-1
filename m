From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uv-sort: init at 0.5.0
Date: Sun, 09 Mar 2025 13:55:15 +0000
Message-ID: <388382.rc1986329882@nixpkgs.nixlore.dev>
In-Reply-To: <388382.patch.699421107e50@nixpkgs.nixlore.dev>
References: <388382@nixpkgs.nixlore.dev> <388382.patch.699421107e50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388382#discussion_r1986329882
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uv-sort/package.nix b/pkgs/by-name/uv/uv-sort/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  build-system = with python3Packages; [
> +    hatchling
> +    uv-dynamic-versioning
> +  ];
> +
> +  nativeCheckInputs = with python3Packages; [
> +    pytestCheckHook
> +  ];

nit and not blocking, but for just one input here you probably don't need to use `with` and it'll increase eval times to remove it
