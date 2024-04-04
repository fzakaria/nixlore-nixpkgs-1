From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Thu, 04 Apr 2024 06:58:47 +0000
Message-ID: <301350.rc1551032652@nixpkgs.nixlore.dev>
In-Reply-To: <301350.r1978865301@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.r1978865301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1551032652
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/substitute/substitute-attrs.nix b/pkgs/build-support/substitute/substitute-attrs.nix
> @@ -0,0 +1,40 @@
> [...]
> +  { substituteAttrs }:
> +
> +  substituteAttrs ./greeting.txt { world = "hello"; }
> +  ```
> +
> +  See ../../test/substitute for tests
> +*/
> +srcOrAttrs: attrs:

If we stick with the two curried arguments, I think it'd be good to flip them. The replacement seem to be "more constant". For example, I find this more likely

```nix
scripts = mapAttrs (k: substituteAttrs { shell = runtimeShell; }) { a = ./a.sh; b = ./b.sh; };
```

than this:

```nix
variants = mapAttrs (k: substituteAttrs ./script.sh) {
  a = { shell = runtimeShell; name = "aye"; };
  b = { shell = runtimeShell; name = "bee"; };
};
```
