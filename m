From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maelstrom-clj: init at 0.2.3
Date: Wed, 10 Jul 2024 14:14:10 +0000
Message-ID: <325642.rc1672361087@nixpkgs.nixlore.dev>
In-Reply-To: <325642.patch.7f3e7bcf4eb1@nixpkgs.nixlore.dev>
References: <325642@nixpkgs.nixlore.dev> <325642.patch.7f3e7bcf4eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325642#discussion_r1672361087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maelstrom-clj/package.nix b/pkgs/by-name/ma/maelstrom-clj/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp maelstrom $out/bin/maelstrom-unwrapped
> +    cp -R lib $out/bin
> +
> +    # see https://github.com/jepsen-io/maelstrom/blob/b91beef83ee40add17dfe0baf2df272869e144cf/pkg/maelstrom
> +    makeWrapper $out/bin/maelstrom-unwrapped $out/bin/maelstrom --set PATH ${lib.makeBinPath runtimeDependencies}

```suggestion
    wrapProgram $out/bin/maelstrom \
      --set PATH ${lib.makeBinPath runtimeDependencies}
```
