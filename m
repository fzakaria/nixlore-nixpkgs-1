From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Sat, 28 Sep 2024 19:31:06 +0000
Message-ID: <345140.rc1779742189@nixpkgs.nixlore.dev>
In-Reply-To: <345140@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#discussion_r1779742189
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/positron/package.nix b/pkgs/by-name/po/positron/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +      "Exec=$out/share/positron/.positron-wrapped %F" \
> +      --replace-fail \
> +      "/usr/share/positron/positron --new-window %F" \
> +      "$out/share/positron/.positron-wrapped --new-window %F"
> +
> +    # Fix libGL.so not found errors.
> +    wrapProgram $out/share/positron/positron \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libglvnd ]}

I've had to add:

```
    mkdir -p $out/bin

    ln -s $out/share/positron/positron $out/bin/positron
```

to make it start on non-nixos linux.
