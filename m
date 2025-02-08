From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mimalloc: Fixes and portability improvements
Date: Sat, 08 Feb 2025 08:34:38 +0000
Message-ID: <380289.rc1947543624@nixpkgs.nixlore.dev>
In-Reply-To: <380289.patch.d8e96f11bba3@nixpkgs.nixlore.dev>
References: <380289@nixpkgs.nixlore.dev> <380289.patch.d8e96f11bba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380289#discussion_r1947543624
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mimalloc/package.nix b/pkgs/by-name/mi/mimalloc/package.nix
> @@ -5,19 +5,20 @@
> [...]
>    version = "2.1.8";
>  
>    src = fetchFromGitHub {
>      owner = "microsoft";
> -    repo = pname;
> -    rev = "v${version}";
> +    repo = "mimalloc";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
