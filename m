From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-hookshot: init module
Date: Tue, 02 Jul 2024 21:59:10 +0000
Message-ID: <323196.rc1663213295@nixpkgs.nixlore.dev>
In-Reply-To: <323196.patch.6974feb92c0c@nixpkgs.nixlore.dev>
References: <323196@nixpkgs.nixlore.dev> <323196.patch.6974feb92c0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323196#discussion_r1663213295
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/hookshot.nix b/nixos/modules/services/matrix/hookshot.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +      package = mkPackageOption pkgs "matrix-hookshot" {};
> +
> +      registrationFile = mkOption {type = types.path;};
> +
> +      settings = mkOption {
> +        type = types.attrs;
> +        example = literalExpression ''

`literalExpression` is used to ensure expressions like `lib.<function> <value>` or `pkgs.<name>` are not evaluated. But there is nothing here that would change by evaluation, so you can just write it as a normal attrset instead.
```nix
example = {
  bridge = {
    ...
  };
  ...
};
```
