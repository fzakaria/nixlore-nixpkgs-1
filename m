From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ppfetch: init at 0.6.0
Date: Sun, 21 Jul 2024 07:15:16 +0000
Message-ID: <328764.rc1685666404@nixpkgs.nixlore.dev>
In-Reply-To: <328764.r2190255503@nixpkgs.nixlore.dev>
References: <328764@nixpkgs.nixlore.dev> <328764.r2190255503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328764#discussion_r1685666404
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ppfetch/default.nix b/pkgs/tools/misc/ppfetch/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "yael333";
> +    repo = "ppfetch";
> +    rev = "acf00175113db7e4bcd04f40596494360d232fdf";
> +    sha256 = "sha256-v1l+0MNY8aruoljf9jAzgrpgFiKgqdWTdLv4o78a8kU=";
> +  };
> +
> +  dontBuild = true;

If there isn't a build phase there is probably also no configure phase, so it could also be disabled:
```suggestion
  dontConfigure = true;
  dontBuild = true;
```
