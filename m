From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] batik: refactor, modernize
Date: Fri, 28 Jun 2024 07:16:12 +0000
Message-ID: <323099.rc1658266975@nixpkgs.nixlore.dev>
In-Reply-To: <323099.patch.82b74001f064@nixpkgs.nixlore.dev>
References: <323099@nixpkgs.nixlore.dev> <323099.patch.82b74001f064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323099#discussion_r1658266975
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/batik/package.nix b/pkgs/by-name/ba/batik/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  meta = with lib; {
> +    description = "Java based toolkit for handling SVG";
> +    homepage = "https://xmlgraphics.apache.org/batik";
> +    license = licenses.asl20;
> +    platforms = platforms.unix;
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +  };
> +}

Close the parenthesis opened for `finalAttrs` (see `stdenvNoCC.mkDerivation` line above):
```suggestion
})
```
