From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crates-lsp: init at version 0.4.3
Date: Sat, 19 Jul 2025 14:15:55 +0000
Message-ID: <380675.rc2217330039@nixpkgs.nixlore.dev>
In-Reply-To: <380675.rc2217316401@nixpkgs.nixlore.dev>
References: <380675@nixpkgs.nixlore.dev> <380675.rc2217316401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380675#discussion_r2217330039
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crates-lsp/package.nix b/pkgs/by-name/cr/crates-lsp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "crates-lsp";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-9+0qgdUn5l9oQQavbnR6rHe5zp5WHhGuRyOXt2Dv8Tw=";
> +  };
> +
> +  cargoHash = "sha256-oS6xi8BH5vCVOimYWsDoW0Na7eUXzeHKKSOwpK9wbu8=";
> +
> +  checkFlags = [

> > I’d expect the issue to originate from the host running the tests, making `buildPlatform` the right choice.
> 
> "host" -> `buildPlatform`?

Yes.

> Your argument makes total sense... but the conclusion should be `hostPlatform`, imho.
> 
> I mean.. very rarely there are tests that actually work in a cross setting, because the tests themselves can't be run on the build machine.
> 
> But this should check `hostPlatform`, pretty sure.

If one were to build the package on `aarch64-darwin` for `x86_64-darwin`, for example through `pkgsCross.x86_64-darwin.crates-lsp`, I’d expect `buildPlatform` to be `aarch64-darwin` and `hostPlatform` `x86_64-darwin`. Is that assumption correct?

Assuming that the tests can be run by (user space) emulation, I’d expect them to succeed in that case.
