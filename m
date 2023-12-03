From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: unstable-2023-10-23 -> unstable-2023-11-27; harec: unstable-2023-10-22 -> unstable-2023-11-29
Date: Sun, 03 Dec 2023 18:38:26 +0000
Message-ID: <271476.rc1413179083@nixpkgs.nixlore.dev>
In-Reply-To: <271476.patch.a47d6e0fd6ed@nixpkgs.nixlore.dev>
References: <271476@nixpkgs.nixlore.dev> <271476.patch.a47d6e0fd6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271476#discussion_r1413179083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +        binutils-unwrapped
> +        harec
> +        qbe
> +      ];
> +    in
> +    ''
> +      wrapProgram $out/bin/hare --prefix PATH : ${binPath}
> +    '';

```suggestion
  postFixup = ''
    wrapProgram $out/bin/hare \
      --prefix PATH : ${lib.makeBinPath [ binutils-unwrapped harec qbe ]}
  '';
```
lets compact this a bit
