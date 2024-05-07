From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.gamble: fix build to use poetry
Date: Tue, 07 May 2024 23:06:29 +0000
Message-ID: <309717.rc1593195941@nixpkgs.nixlore.dev>
In-Reply-To: <309717.patch.c443d4016e96@nixpkgs.nixlore.dev>
References: <309717@nixpkgs.nixlore.dev> <309717.patch.c443d4016e96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309717#discussion_r1593195941
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gamble/default.nix b/pkgs/development/python-modules/gamble/default.nix
> @@ -1,22 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jpetrucciani";
> +    repo = "gamble";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-eHosY/JfJr317S7WI8phy7DNHf3cZzs6c5MMfw7yzAE=";
>    };
>  
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
