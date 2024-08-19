From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions.lix_2_91: init
Date: Mon, 19 Aug 2024 08:05:14 +0000
Message-ID: <334269.rc1721369448@nixpkgs.nixlore.dev>
In-Reply-To: <334269.patch.c03be88f05cf@nixpkgs.nixlore.dev>
References: <334269@nixpkgs.nixlore.dev> <334269.patch.c03be88f05cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334269#discussion_r1721369448
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -57,6 +60,14 @@ lib.makeExtensible (self: ({
> [...]
> -  latest = self.lix_2_90;
> -  stable = self.lix_2_90;
> -}))
> +  lix_2_91 = (
> +    common {
> +      version = "2.91.0";
> +      hash = "sha256-Rosl9iA9MybF5Bud4BTAQ9adbY81aGmPfV8dDBGl34s=";
> +      docCargoHash = "sha256-KOn1fXF7k7c/0e5ZCNZwt3YZmjL1oi5A2mhwxQWKaUo=";

This is the merged patch from the gerrit ticket above
```suggestion
      docCargoHash = "sha256-KOn1fXF7k7c/0e5ZCNZwt3YZmjL1oi5A2mhwxQWKaUo=";
      
      patches = [
        # TODO: Remove next release
        # Fixes cross compilation targets
        # https://gerrit.lix.systems/c/lix/+/1762
        (fetchpatch {
          url = "https://git.lix.systems/lix-project/lix/commit/41a0b08e646b54b27ae49fb4c23e0c45c60369ca.patch";
          hash = "sha256-TZauU4RIsn07xv9vZ33amrDvCLMbrtcHs1ozOTLgu98=";
        })
      ];
```
