From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juliaup: init at v1.17.13
Date: Sat, 19 Apr 2025 07:32:36 +0000
Message-ID: <399988.rc2051421390@nixpkgs.nixlore.dev>
In-Reply-To: <399988.patch.03fbcc26eda4@nixpkgs.nixlore.dev>
References: <399988@nixpkgs.nixlore.dev> <399988.patch.03fbcc26eda4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399988#discussion_r2051421390
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/juliaup/package.nix b/pkgs/by-name/ju/juliaup/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "juliaup";
> +  version = "v1.17.13";
> +
> +  src = fetchFromGitHub {
> +    owner = "JuliaLang";
> +    repo = pname;

```suggestion
    repo = "juliaup";
```
Do not rely on the repo matching the package name, it won't always match (example: https://github.com/orgs/catppuccin/repositories)
