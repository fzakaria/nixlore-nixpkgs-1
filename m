From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smtp4dev: init at 3.3.4
Date: Fri, 17 May 2024 18:40:55 +0000
Message-ID: <301010.rc1605419457@nixpkgs.nixlore.dev>
In-Reply-To: <301010.rc1605391165@nixpkgs.nixlore.dev>
References: <301010@nixpkgs.nixlore.dev> <301010.rc1605391165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301010#discussion_r1605419457
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  inherit version src npmRoot;
> +  pname = "smtp4dev";
> +
> +  nativeBuildInputs = [
> +    nodejs
> +    nodejs.python
> +    npmHooks.npmConfigHook
> +    gcc

Yes, but `buildDotnetModule` uses `stdenvNoCC`. Maybe it should be pulled from `stdenv.cc.cc` instead of `gcc`?
