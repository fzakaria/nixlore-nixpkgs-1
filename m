From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smatch: fix scan of standard headers, collect system headers
Date: Mon, 28 Apr 2025 15:03:36 +0000
Message-ID: <327513.rc2063867441@nixpkgs.nixlore.dev>
In-Reply-To: <327513.patch.d3f7bc4a1e8b@nixpkgs.nixlore.dev>
References: <327513@nixpkgs.nixlore.dev> <327513.patch.d3f7bc4a1e8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327513#discussion_r2063867441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smatch/package.nix b/pkgs/by-name/sm/smatch/package.nix
> @@ -5,27 +5,46 @@
> [...]
>    inherit version;
>  
>    src = fetchFromGitHub {
>      owner = "error27";
>      repo = "smatch";
> -    rev = version;
> -    sha256 = "sha256-Pv3bd2cjnQKnhH7TrkYWfDEeaq6u/q/iK1ZErzn6bME=";
> +    rev = "refs/tags/${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
