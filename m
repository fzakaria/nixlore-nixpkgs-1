From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xed: 2024.02.22 -> 2025.03.02
Date: Sun, 13 Jul 2025 16:33:25 +0000
Message-ID: <414637.rc2203459540@nixpkgs.nixlore.dev>
In-Reply-To: <414637.patch.10606ff13f72@nixpkgs.nixlore.dev>
References: <414637@nixpkgs.nixlore.dev> <414637.patch.10606ff13f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414637#discussion_r2203459540
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xed/package.nix b/pkgs/by-name/xe/xed/package.nix
> @@ -4,56 +4,92 @@
> [...]
> +    inherit mbuild;
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--subpackage"
> +        "mbuild"
> +      ];
> +    };
> +  };

Does this actually work? I think it doesn't, because main package and sub package are not from the same source.

The feature was added in https://github.com/Mic92/nix-update/pull/311 - but the docs (and also its source code) say that only hashes will be updated and the version not bumped. This was also the result from my first tests quite a while ago.

Has this changed today? Does it actually work here / did you test it?
