From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: add a compiler wrapper
Date: Thu, 16 Nov 2023 20:41:37 +0000
Message-ID: <267876.rc1396308200@nixpkgs.nixlore.dev>
In-Reply-To: <267876.patch.e8251fa5ac98@nixpkgs.nixlore.dev>
References: <267876@nixpkgs.nixlore.dev> <267876.patch.e8251fa5ac98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267876#discussion_r1396308200
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rustc-wrapper/default.nix b/pkgs/build-support/rust/rustc-wrapper/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    description = "${rustc.meta.description} (wrapper script)";
> +    priority = 10;
> +  };
> +} ''
> +  mkdir -p $out/bin
> +  ln -s ${rustc}/bin/* $out/bin
> +  rm $out/bin/rustc
> +  substituteAll ${./rustc-wrapper.sh} $out/bin/rustc

Do you mind inlining `rustc-wrapper.sh` here as a `pkgs.writeSomething ''`-string?

Since `rustc-wrapper` is a (very) mass-rebuild-triggering package this will allow people to add blocks like:

```nix
'' + lib.optionalString condition-which-is-false-on-Hydra-builds ''
  stuff
'' + ''
```

without having to send their PRs to `staging`.  It's also really handy for local development.

After 23.11 branch-off I plan to convert `cc-wrapper` to this style, for the same reason.
