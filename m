From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek-todo: init at 2.0.14
Date: Mon, 04 Nov 2024 07:28:55 +0000
Message-ID: <347525.rc1827282551@nixpkgs.nixlore.dev>
In-Reply-To: <347525.patch.c061ca35a8fc@nixpkgs.nixlore.dev>
References: <347525@nixpkgs.nixlore.dev> <347525.patch.c061ca35a8fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347525#discussion_r1827282551
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sleek-todo/package.nix b/pkgs/by-name/sl/sleek-todo/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +    ];
> +  };
> +  appimageContents = appimageTools.extract { inherit pname version src; };
> +in
> +if stdenv.isDarwin then

```suggestion
if stdenv.hostPlatform.isDarwin then
```
