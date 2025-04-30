From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcat: init at 0.1.5
Date: Wed, 30 Apr 2025 17:28:49 +0000
Message-ID: <403103.rc2069155581@nixpkgs.nixlore.dev>
In-Reply-To: <403103.patch.371abaf4dc89@nixpkgs.nixlore.dev>
References: <403103@nixpkgs.nixlore.dev> <403103.patch.371abaf4dc89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403103#discussion_r2069155581
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcat/package.nix b/pkgs/by-name/mc/mcat/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Skardyy";
> +    repo = "mcat";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-+wpcLf94FJhkufytKgVnRonivH9CVY/X0+bXx3Z8HKI=";
> +  };
> +
> +  cargoHash = "sha256-pi/nts8YqXms5ps6bt+KQRh8twvk5qfkh5FF+/0tMOE=";

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "sha256-pi/nts8YqXms5ps6bt+KQRh8twvk5qfkh5FF+/0tMOE=";
```
(only required if you wanted to backport this to 24.11)
