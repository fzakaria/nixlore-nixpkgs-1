From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otree: init at 0.2.0
Date: Thu, 06 Jun 2024 19:03:40 +0000
Message-ID: <316252.rc1630077507@nixpkgs.nixlore.dev>
In-Reply-To: <316252.patch.0cfd2978d6b2@nixpkgs.nixlore.dev>
References: <316252@nixpkgs.nixlore.dev> <316252.patch.0cfd2978d6b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316252#discussion_r1630077507
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otree/package.nix b/pkgs/by-name/ot/otree/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    # FIXME: this should no longer be needed in the next release.
> +    leaveDotGit = true; # needed by build.rs
> +  };
> +
> +  # TODO: remove the git dependency via use of BUILD_OTREE_WITH_GIT_INFO and CARGO_PKG_VERSION for the next release.
> +  nativeBuildInputs = [ git ];
> +
> +  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdks.frameworks.IOKit;

@0x61nas My previous suggestion contained a typo (it's `apple_sdk` not `apple_sdks`), apologies for that…

```suggestion
  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.IOKit;
```
