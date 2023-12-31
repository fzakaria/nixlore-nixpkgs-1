From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] extism-cli: 0.1.0 -> 0.3.8
Date: Sun, 31 Dec 2023 11:45:42 +0000
Message-ID: <277606.rc1438870282@nixpkgs.nixlore.dev>
In-Reply-To: <277606.patch.c387a33b18f9@nixpkgs.nixlore.dev>
References: <277606@nixpkgs.nixlore.dev> <277606.patch.c387a33b18f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277606#discussion_r1438870282
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/extism-cli/default.nix b/pkgs/development/tools/extism-cli/default.nix
> @@ -1,37 +1,29 @@
> [...]
> +  doCheck = false; # Tests require network access
>  
>    meta = with lib; {
>      description = "The extism CLI is used to manage Extism installations";
>      homepage = "https://github.com/extism/cli";
>      license = licenses.bsd3;
> -    maintainers = with maintainers; [ ];
> +    maintainers = with maintainers; [ zshipko ];

```suggestion
    mainProgram = "extism";
    maintainers = with maintainers; [ zshipko ];
```
mainProgram is a nice meta attribute allowing things like `lib.getExe` or `nix run` to find a sensible binary.
