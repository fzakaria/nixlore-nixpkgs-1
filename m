From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Tue, 12 Dec 2023 18:25:05 +0000
Message-ID: <270537.rc1424416768@nixpkgs.nixlore.dev>
In-Reply-To: <270537.rc1421847207@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.rc1421847207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1424416768
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -148,10 +159,131 @@ in
> [...]
> +  packagesFromDirectory =
> +    # Options.
> +    {
> +      # `pkgs.callPackage`
> +      #
> +      # Type:
> +      #   (Path | AttrSet -> a) -> AttrSet -> a
> +      callPackage

But also I could see adding another argument to provide overrides, maybe bundling this up with `lib.makeScope`:

```nix
packagesFromDirectoryRecursive {
  overrides = self: {
    packageName = {
      useX11 = false;
      python = self.python2;
    };
  };
}
```
