From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simdutf: init at 4.0.5
Date: Thu, 30 Nov 2023 02:52:06 +0000
Message-ID: <270395.rc1410095665@nixpkgs.nixlore.dev>
In-Reply-To: <270395.patch.791984bf189c@nixpkgs.nixlore.dev>
References: <270395@nixpkgs.nixlore.dev> <270395.patch.791984bf189c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270395#discussion_r1410095665
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simdutf/package.nix b/pkgs/by-name/si/simdutf/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    substituteInPlace tools/CMakeLists.txt --replace "-Wl,--gc-sections" ""
> +  '';
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  buildInputs = [

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [
```
