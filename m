From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crates-lsp: init at version 0.4.3
Date: Sat, 19 Jul 2025 13:17:00 +0000
Message-ID: <380675.rc2217316401@nixpkgs.nixlore.dev>
In-Reply-To: <380675.patch.f2dc774b222b@nixpkgs.nixlore.dev>
References: <380675@nixpkgs.nixlore.dev> <380675.patch.f2dc774b222b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380675#discussion_r2217316401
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

```suggestion
  checkFlags = lib.optionals (with stdenv.buildPlatform; isx86_64 && isDarwin) [
```

I was wondering which of `buildPlatform` or `hostPlatform` is more appropriate. This would obviously only make a difference for cross builds, but I’d expect the issue to originate from the host running the tests, making `buildPlatform` the right choice.
