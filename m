From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dep-tree: init at 0.20.3
Date: Thu, 04 Jul 2024 09:30:21 +0000
Message-ID: <319146.rc1665426375@nixpkgs.nixlore.dev>
In-Reply-To: <319146.patch.4d8ba53242c8@nixpkgs.nixlore.dev>
References: <319146@nixpkgs.nixlore.dev> <319146.patch.4d8ba53242c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319146#discussion_r1665426375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dep-tree/package.nix b/pkgs/by-name/de/dep-tree/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    preCheck =
> +      let
> +        testFarm = linkFarm "dep-tree_testDeps-farm" testDeps;
> +      in
> +      ''
> +        substituteInPlace internal/tui/tui_test.go \
> +          --replace-fail /tmp/dep-tree-tests ${testFarm}
> +      '';

```suggestion
    preCheck = ''
      substituteInPlace internal/tui/tui_test.go \
        --replace-fail /tmp/dep-tree-tests ${linkFarm "dep-tree_testDeps-farm" testDeps}
    '';
```
