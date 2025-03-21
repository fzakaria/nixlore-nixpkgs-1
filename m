From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint-langserver: 0.0.9 -> 0.0.10
Date: Fri, 21 Mar 2025 07:08:40 +0000
Message-ID: <391647.rc2006978026@nixpkgs.nixlore.dev>
In-Reply-To: <391647.patch.97cf39c20fc8@nixpkgs.nixlore.dev>
References: <391647@nixpkgs.nixlore.dev> <391647.patch.97cf39c20fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391647#discussion_r2006978026
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golangci-lint-langserver/package.nix b/pkgs/by-name/go/golangci-lint-langserver/package.nix
> @@ -1,29 +1,36 @@
> [...]
>    subPackages = [ "." ];
>  
> -  meta = with lib; {
> +  nativeCheckInputs = [ golangci-lint ];
> +
> +  preCheck = ''
> +    HOME=$(mktemp -d)
> +  '';

```suggestion
  nativeCheckInputs = [
    golangci-lint
    writableTmpDirAsHomeHook
  ];
```
