From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaribcaption: init at 1.1.1
Date: Wed, 01 Nov 2023 08:37:21 +0000
Message-ID: <264675.rc1378523303@nixpkgs.nixlore.dev>
In-Reply-To: <264675.patch.4ae49638cd9d@nixpkgs.nixlore.dev>
References: <264675@nixpkgs.nixlore.dev> <264675.patch.4ae49638cd9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264675#discussion_r1378523303
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libaribcaption/package.nix b/pkgs/by-name/li/libaribcaption/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
> +
> +  buildInputs =
> +    lib.optionals (!stdenv.isDarwin) [

Nit: This is a bit ugly. You'd usually see this instead:

```suggestion
  buildInputs = lib.optionals (!stdenv.isDarwin) [
```
