From: "mtlynch" <mtlynch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fusion: init at 0.8.9
Date: Sun, 19 Jan 2025 20:04:13 +0000
Message-ID: <353616.rc1921623437@nixpkgs.nixlore.dev>
In-Reply-To: <353616.patch.03138ec3a960@nixpkgs.nixlore.dev>
References: <353616@nixpkgs.nixlore.dev> <353616.patch.03138ec3a960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353616#discussion_r1921623437
X-GitHub-Login: mtlynch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fusion/package.nix b/pkgs/by-name/fu/fusion/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  subPackages = [ "cmd/server" ];
> +
> +  overrideModAttrs = prev: {
> +    nativeBuildInputs = prev.nativeBuildInputs ++ [ mockgen ];
> +
> +    preBuild = ''
> +      go generate ./...

As of 0.8.11, this is no longer needed (see https://github.com/0x2E/fusion/commit/d6194e3fc72d3375b286500f33402e6e752d7c72)
