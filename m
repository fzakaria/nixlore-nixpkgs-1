From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kulala-ls: init at 1.9.0
Date: Mon, 10 Mar 2025 12:43:25 +0000
Message-ID: <385105.rc1987212612@nixpkgs.nixlore.dev>
In-Reply-To: <385105.patch.061de180a770@nixpkgs.nixlore.dev>
References: <385105@nixpkgs.nixlore.dev> <385105.patch.061de180a770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385105#discussion_r1987212612
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kulala-ls/package.nix b/pkgs/by-name/ku/kulala-ls/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  meta = with lib; {
> +    description = "A minimal language server for HTTP syntax.";
> +    homepage = "https://github.com/mistweaverco/kulala-ls";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ dtomvan ];
> +    mainProgram = "kulala-ls";
> +    platforms = platforms.all;
> +  };

```suggestion
  meta = {
    description = "Minimal language server for HTTP syntax";
    homepage = "https://github.com/mistweaverco/kulala-ls";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ dtomvan ];
    mainProgram = "kulala-ls";
    platforms = lib.platforms.all;
  };
```
Also consider dropping "platforms.all" to fallback to the platforms of nodejs.
