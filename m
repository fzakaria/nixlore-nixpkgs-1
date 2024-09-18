From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-hookshot: init module
Date: Wed, 18 Sep 2024 08:50:14 +0000
Message-ID: <323196.rc1764655280@nixpkgs.nixlore.dev>
In-Reply-To: <323196.patch.6974feb92c0c@nixpkgs.nixlore.dev>
References: <323196@nixpkgs.nixlore.dev> <323196.patch.6974feb92c0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323196#discussion_r1764655280
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/hookshot.nix b/nixos/modules/services/matrix/hookshot.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +      package = lib.mkPackageOption pkgs "matrix-hookshot" {};
> +
> +      registrationFile = lib.mkOption {
> +        type = lib.types.path;
> +        description = ''
> +          Appservice registration file.
> +          As it contains communication tokens, you may not want to add this to the publicly readable Nix store in some scenarios.

"communication tokens" doesn't seem to be a term-of-art for Matrix (no relevant hits on a web search) and a more-direct formulation might be clearer anyhow:
```suggestion
          As it contains secret tokens, you may not want to add this to the publicly readable Nix store.
```
