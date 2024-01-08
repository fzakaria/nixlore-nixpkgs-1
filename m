From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add note on which variables are effective for `runCommand`
Date: Mon, 08 Jan 2024 11:02:51 +0000
Message-ID: <267294.rc1444455386@nixpkgs.nixlore.dev>
In-Reply-To: <267294.patch.25c0077a3120@nixpkgs.nixlore.dev>
References: <267294@nixpkgs.nixlore.dev> <267294.patch.25c0077a3120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267294#discussion_r1444455386
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -9,31 +9,35 @@ in
> [...]
> +     `runCommandCC` uses the default stdenv, `pkgs.stdenv`.
>  
> -   runCommand "name" {envVariable = true;} ''echo hello > $out''
> -   runCommandCC "name" {} ''gcc -o myfile myfile.c; cp myfile $out'';
> +     Example:
>  
> +     runCommand "name" {envVariable = true;} ''echo hello > $out''
> +     runCommandCC "name" {} ''gcc -o myfile myfile.c; cp myfile $out'';

```suggestion
     ```nix
     runCommand "name" {envVariable = true;} ''echo hello > $out'';
     ```

     ```nix
     runCommandCC "name" {} ''gcc -o myfile myfile.c; cp myfile $out'';
     ```
```
