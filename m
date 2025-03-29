From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-compare: init at 20250223
Date: Sat, 29 Mar 2025 04:55:57 +0000
Message-ID: <341767.rc2019710404@nixpkgs.nixlore.dev>
In-Reply-To: <341767.patch.2484da95b615@nixpkgs.nixlore.dev>
References: <341767@nixpkgs.nixlore.dev> <341767.patch.2484da95b615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341767#discussion_r2019710404
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/video-compare/package.nix b/pkgs/by-name/vi/video-compare/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "pixop";
> +    repo = "video-compare";
> +    tag = version;
> +    hash = "sha256-h74TWXPcbIjfejGfHnjKZqKzpV0DIkC5llSD1jmiDDY=";
> +  };
> +

```suggestion

  postPatch = ''
    substituteInPlace makefile \
      --replace-fail 'CXX = g++' ""
  '';

```

Use c++ we provide, fix build on darwin
