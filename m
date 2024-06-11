From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glslviewer: 1.6.8 -> 3.2.4
Date: Tue, 11 Jun 2024 22:35:13 +0000
Message-ID: <316405.rc1635552373@nixpkgs.nixlore.dev>
In-Reply-To: <316405.patch.e8567f64d750@nixpkgs.nixlore.dev>
References: <316405@nixpkgs.nixlore.dev> <316405.patch.e8567f64d750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316405#discussion_r1635552373
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glslviewer/default.nix b/pkgs/development/tools/glslviewer/default.nix
> @@ -1,59 +1,53 @@
> [...]
>      license = licenses.bsd3;
> -    platforms = platforms.linux ++ platforms.darwin;
> -    maintainers = [ maintainers.hodapp ];
> +    maintainers = [maintainers.hodapp];
> +    platforms = platforms.unix;
> +    mainProgram = "glslViewer";
>      # never built on aarch64-darwin since first introduction in nixpkgs
>      broken = stdenv.isDarwin && stdenv.isAarch64;

```suggestion
    broken = stdenv.isDarwin;
```
