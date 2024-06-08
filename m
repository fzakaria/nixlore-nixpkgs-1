From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-js-debug: init at 1.90.0
Date: Sat, 08 Jun 2024 08:31:25 +0000
Message-ID: <305824.rc1631966839@nixpkgs.nixlore.dev>
In-Reply-To: <305824.rc1623616713@nixpkgs.nixlore.dev>
References: <305824@nixpkgs.nixlore.dev> <305824.rc1623616713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305824#discussion_r1631966839
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-js-debug/package.nix b/pkgs/by-name/vs/vscode-js-debug/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +        echo "The output was:" >&2
> +        echo "$output" >&2
> +        exit 1
> +      fi
> +    else
> +      echo "js-debug returned a non-zero exit code." >&2
> +      echo "$output" >&2
> +      exit 1

I confirm:
```
error: builder for '/nix/store/7iqzy2j3w9zw8r0ckz0ax9x82xnjcyk6-vscode-js-debug-test.drv' failed with exit code 3
```

The whole `if/else` block can be deleted.
