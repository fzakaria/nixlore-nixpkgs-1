From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] loot: init at 0.23.0
Date: Mon, 02 Dec 2024 06:54:51 +0000
Message-ID: <271028.rc1865315031@nixpkgs.nixlore.dev>
In-Reply-To: <271028.patch.c7c9a60e5e92@nixpkgs.nixlore.dev>
References: <271028@nixpkgs.nixlore.dev> <271028.patch.c7c9a60e5e92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271028#discussion_r1865315031
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loot/package.nix b/pkgs/by-name/lo/loot/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +  pname = "loot";
> +  version = "0.23.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "loot";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-/jyAKslJBShwHhREEAi6YVty+Rfq6TO19U5gN9V2ljA=";

```suggestion
    hash = "sha256-/BoMSIHv0chS2AxhlY91kEQtSUCqLgAegYzwBPU/rKw=";
```
I would advise to patch the CMake file instead of `leaveDotGit = true`, it seems the fetch is not deterministic.
