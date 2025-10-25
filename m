From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Sat, 25 Oct 2025 18:16:09 +0000
Message-ID: <412668.rc2462979107@nixpkgs.nixlore.dev>
In-Reply-To: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2462979107
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/librechat.nix b/nixos/tests/librechat.nix
> @@ -0,0 +1,30 @@
> +{
> +  name = "librechat";
> +
> +  nodes.machine = {
> +    # Run this test with NIXPKGS_ALLOW_UNFREE=1

This doesn't error out without `NIXPKGS_ALLOW_UNFREE=1` and automated tools like r-ryantm can run the tests on a package update.
```suggestion
  node.pkgsReadOnly = false;

  nodes.machine =
    { lib, ... }:
    {
      nixpkgs.config.allowUnfreePredicate =
        pkg:
        builtins.elem (lib.getName pkg) [
          "mongodb"
        ];
        
```
