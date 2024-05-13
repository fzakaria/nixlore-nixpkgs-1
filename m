From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jailer: init at 16.1.4
Date: Mon, 13 May 2024 16:53:09 +0000
Message-ID: <311371.rc1598774892@nixpkgs.nixlore.dev>
In-Reply-To: <311371.patch.da485837092c@nixpkgs.nixlore.dev>
References: <311371@nixpkgs.nixlore.dev> <311371.patch.da485837092c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311371#discussion_r1598774892
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jailer/package.nix b/pkgs/by-name/ja/jailer/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Jailer is a tool for database subsetting and relational data browsing";
> +    license = licenses.asl20;
> +    homepage = "https://github.com/Wisser/Jailer";
> +    changelog = "https://github.com/Wisser/Jailer/releases/tag/${version}";
> +    maintainers = with maintainers; [ guillaumematheron ];
> +    mainProgram = "jailer";

[Avoid `with lib;`](https://github.com/NixOS/nixpkgs/issues/208242)

```suggestion
  meta = {
    description = "Jailer is a tool for database subsetting and relational data browsing";
    license = lib.licenses.asl20;
    homepage = "https://github.com/Wisser/Jailer";
    changelog = "https://github.com/Wisser/Jailer/releases/tag/${finalAttrs.version}";
    maintainers = with lib.maintainers; [ guillaumematheron ];
    mainProgram = "jailer";
```
