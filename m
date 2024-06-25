From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supermariowar: init at 2.0-unstable-2024-06-22
Date: Tue, 25 Jun 2024 05:27:24 +0000
Message-ID: <321668.rc1652006342@nixpkgs.nixlore.dev>
In-Reply-To: <321668.patch.15582e9b5ff1@nixpkgs.nixlore.dev>
References: <321668@nixpkgs.nixlore.dev> <321668.patch.15582e9b5ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321668#discussion_r1652006342
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supermariowar/package.nix b/pkgs/by-name/su/supermariowar/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +      $out/games/$app --datadir $out/share/games/smw
> +    EOF
> +      chmod +x $out/bin/$app
> +    done
> +
> +    ln -s $out/games/smw-server $out/bin/smw-server
> +  '';
> +

```suggestion
  passthru.updateScript = unstableGitUpdater { };
```

If we are staying on master, then it's a good idea to add an updateScript as well.

So running an update becomes easier.
```bash
nix-shell maintainers/scripts/update.nix --argstr package supermariowar
```
