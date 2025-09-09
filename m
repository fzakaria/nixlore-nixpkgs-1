From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxglove-studio: init at 2.22.0
Date: Tue, 09 Sep 2025 21:37:34 +0000
Message-ID: <383690.rc2334871315@nixpkgs.nixlore.dev>
In-Reply-To: <383690.patch.7defb628c72b@nixpkgs.nixlore.dev>
References: <383690@nixpkgs.nixlore.dev> <383690.patch.7defb628c72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383690#discussion_r2334871315
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  src = fetchurl {
> +    url = "https://get.foxglove.dev/desktop/latest/foxglove-studio-2.22.0-linux-amd64.deb";
> +    hash = "sha256-5atLi9oXHoo0q1b/NHMC4bciFTQPWvD2xJkYEW8374w=";
> +  };
> +
> +in
> +stdenv.mkDerivation {
> +  name = "foxglove-${version}";

The `name` attribute value should not be dynamic. Please add a `version` attribute.
```suggestion
  name = "foxglove-studio";
```
