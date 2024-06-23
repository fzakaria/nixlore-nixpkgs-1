From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smtp4dev: init at 3.3.4
Date: Sun, 23 Jun 2024 04:50:04 +0000
Message-ID: <301010.rc1649903659@nixpkgs.nixlore.dev>
In-Reply-To: <301010.patch.eacaf543eabf@nixpkgs.nixlore.dev>
References: <301010@nixpkgs.nixlore.dev> <301010.patch.eacaf543eabf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301010#discussion_r1649903659
X-GitHub-Login: JohnRTitor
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

Seems to be working with `clang` and `stdenv.cc`
```suggestion
    stdenv.cc # c compiler is needed for compiling npm-deps
```
