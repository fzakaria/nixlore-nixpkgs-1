From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpm: fix incorrect config paths by referencing janet store path
Date: Mon, 22 Dec 2025 20:57:07 +0000
Message-ID: <414808.rc2641212723@nixpkgs.nixlore.dev>
In-Reply-To: <414808.patch.2bed4702a5ab@nixpkgs.nixlore.dev>
References: <414808@nixpkgs.nixlore.dev> <414808.patch.2bed4702a5ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414808#discussion_r2641212723
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/janet/jpm.nix b/pkgs/development/interpreters/janet/jpm.nix
> @@ -48,13 +48,18 @@ stdenv.mkDerivation rec {
>  
>      janet bootstrap.janet configs/${platformFile}
>  
> +    # patch default config to use janet's path instead of jpm itself
> +    substituteInPlace $out/lib/janet/jpm/default-config.janet \
> +      --replace $out ${janet}

```suggestion
      --replace-fail $out ${janet}
```
