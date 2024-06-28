From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snowsql: Add support for darwin platforms
Date: Fri, 28 Jun 2024 08:37:24 +0000
Message-ID: <320328.rc1658359410@nixpkgs.nixlore.dev>
In-Reply-To: <320328.patch.4846c7a5f20a@nixpkgs.nixlore.dev>
References: <320328@nixpkgs.nixlore.dev> <320328.patch.4846c7a5f20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320328#discussion_r1658359410
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snowsql/linux.nix b/pkgs/applications/misc/snowsql/linux.nix
> @@ -0,0 +1,45 @@
> [...]
> +        $out/lib/snowsql
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper $out/lib/snowsql $out/bin/snowsql \
> +      --set LD_LIBRARY_PATH "${libPath}":"$out/lib"
> +  '';
> +}

Close parenthesis opened before finalAttrs on the `stdenvNoCC.mkDerivation) line above.
```suggestion
})
```
