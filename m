From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Mon, 28 Oct 2024 00:04:23 +0000
Message-ID: <345140.rc1818220979@nixpkgs.nixlore.dev>
In-Reply-To: <345140.r2397669897@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev> <345140.r2397669897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#discussion_r1818220979
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/positron/package.nix b/pkgs/by-name/po/positron/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +          "Exec=$out/share/positron/.positron-wrapped %F" \
> +          --replace-fail \
> +          "/usr/share/positron/positron --new-window %F" \
> +          "$out/share/positron/.positron-wrapped --new-window %F"
> +
> +        # Fix libGL.so not found errors.
> +        wrapProgram $out/share/positron/positron \
> +          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libglvnd ]}

```suggestion
        wrapProgram "$out/share/positron/positron" \
          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libglvnd ]}"
```
