From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tg-archive: init at 1.1.3
Date: Mon, 20 May 2024 19:45:49 +0000
Message-ID: <303121.rc1607197932@nixpkgs.nixlore.dev>
In-Reply-To: <303121.patch.aa4afc89317e@nixpkgs.nixlore.dev>
References: <303121@nixpkgs.nixlore.dev> <303121.patch.aa4afc89317e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303121#discussion_r1607197932
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tg/tg-archive/package.nix b/pkgs/by-name/tg/tg-archive/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "tg-archive";
> +  version = "1.1.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "knadh";
> +    repo = pname;

```suggestion
    repo = "tg-archive";
```

`repo = pname;` is good for DRY but creates a binding that goes too far, please take a look at: https://github.com/nix-community/nixpkgs-lint/issues/21
