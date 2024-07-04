From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlang dscanner: init at 0.16.0-beta.4
Date: Thu, 04 Jul 2024 21:01:02 +0000
Message-ID: <302165.rc1666061521@nixpkgs.nixlore.dev>
In-Reply-To: <302165.patch.989382be20ca@nixpkgs.nixlore.dev>
References: <302165@nixpkgs.nixlore.dev> <302165.patch.989382be20ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302165#discussion_r1666061521
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dscanner/package.nix b/pkgs/by-name/ds/dscanner/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ gnumake ldc];
> +
> +  preBuild = ''
> +    mkdir -p bin
> +    echo "${finalAttrs.version}" > bin/githash.txt

These quotes aren't necessary
```suggestion
    echo ${finalAttrs.version} > bin/githash.txt
```
