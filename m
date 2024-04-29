From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyb: 1.80 -> 1.81
Date: Mon, 29 Apr 2024 07:20:11 +0000
Message-ID: <307668.rc1582631717@nixpkgs.nixlore.dev>
In-Reply-To: <307668.patch.b81440020ef2@nixpkgs.nixlore.dev>
References: <307668@nixpkgs.nixlore.dev> <307668.patch.b81440020ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307668#discussion_r1582631717
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gyb/default.nix b/pkgs/tools/backup/gyb/default.nix
> @@ -28,14 +27,19 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
>      runHook postInstall
>    '';
>  
>    checkPhase = ''
> +    runHook preCheck
> +
> +    unset PYTHONPATH

Main fix for the build is this. No idea why this is now necessary when it worked before. Without unsetting the `PYTHONPATH` we get:
```console
Traceback (most recent call last):
  File "/nix/store/j3axr9ynpbhwgpg2ax0hqvxqvq91c0h7-gyb-1.80/bin/.gyb-wrapped", line 87, in <module>
    import google.oauth2.service_account
ModuleNotFoundError: No module named 'google.oauth2'
```
