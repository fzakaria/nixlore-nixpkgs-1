From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposilitePlugins: init at 3.5.19
Date: Tue, 26 Nov 2024 21:54:15 +0000
Message-ID: <355505.rc1859273971@nixpkgs.nixlore.dev>
In-Reply-To: <355505.patch.616acf5388fb@nixpkgs.nixlore.dev>
References: <355505@nixpkgs.nixlore.dev> <355505.patch.616acf5388fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355505#discussion_r1859273971
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reposilite/plugins.nix b/pkgs/by-name/re/reposilite/plugins.nix
> @@ -0,0 +1,44 @@
> [...]
> +      let
> +        fancyName = lib.concatStrings [
> +          (lib.toUpper (builtins.substring 0 1 name))
> +          (builtins.substring 1 ((builtins.stringLength name) - 1) name)
> +        ];
> +      in
> +      self.callPackage (
> +        { fetchurl }:

```suggestion
    fetchPlugin = self.callPackage (
      {
        lib,
        fetchurl,
        reposilite
      }:
      
      lib.makeOverridable (
        {
          name,
          hash
        }:
        
        let
          inherit (reposilite) version;
          fancyName =
            lib.toUpper (builtins.substring 0 1 name)
            + builtins.substring 1 ((builtins.stringLength name) - 1) name;
        in

```

This should be exposed with the rest of the set, since it's a pretty useful way to grab plugins

We can also make it easier to override, similar to `fetchFromGitHub` and friends
