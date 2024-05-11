From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Sat, 11 May 2024 06:09:01 +0000
Message-ID: <310343.rc1597365192@nixpkgs.nixlore.dev>
In-Reply-To: <310343.r2051088196@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.r2051088196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1597365192
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/g3po/default.nix b/pkgs/tools/security/ghidra/extensions/g3po/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "f1bc558987a86292f097dba05e82c83b76286b24";
> +    sha256 = "sha256-/tuBk3PXMsL1Gj+KGLdDJZNwp9N8faocoy6UPjpCQyU=";
> +  };
> +
> +  postPatch = ''
> +    # Replace subprocesses with store versions
> +    cd g3po
> +    substituteInPlace g3po.py --replace '"curl"' '"${curl}/bin/curl"'

--replace is deprecated 
```suggestion
    substituteInPlace g3po.py --replace-fail '"curl"' '"${curl}/bin/curl"'
```
