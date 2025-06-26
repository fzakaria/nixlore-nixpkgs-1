From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitsnpicas: init at 2.1
Date: Thu, 26 Jun 2025 11:14:51 +0000
Message-ID: <409810.rc2168821777@nixpkgs.nixlore.dev>
In-Reply-To: <409810.patch.29ed443f2cf1@nixpkgs.nixlore.dev>
References: <409810@nixpkgs.nixlore.dev> <409810.patch.29ed443f2cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409810#discussion_r2168821777
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitsnpicas/package.nix b/pkgs/by-name/bi/bitsnpicas/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    homepage = "https://github.com/kreativekorp/bitsnpicas";
> +    # Written in https://github.com/kreativekorp/bitsnpicas/blob/v2.1/main/java/BitsNPicas/LICENSE
> +    license = lib.licenses.mpl11;
> +    mainProgram = "bitsnpicas";
> +    maintainers = with lib.maintainers; [
> +      kachick
> +    ];
> +    inherit (jdk.meta) platforms;

Upstream clearly supports Windows, especially for keyedit. https://github.com/kreativekorp/bitsnpicas/blob/ee1627fa7a8b40754aeff13a479305dd0a4df3bd/main/java/BitsNPicas/src/com/kreative/keyedit/install-nonbmp.html#L5-L9

So, can I add Windows here?

```console
> nix eval .#jdk.meta.platforms
[ "i686-linux" "x86_64-linux" "aarch64-linux" "armv7l-linux" "armv6l-linux" "powerpc64le-linux" "riscv64-linux" "aarch64-darwin" "x86_64-darwin" ]
```
