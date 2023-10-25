From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 25 Oct 2023 18:54:02 +0000
Message-ID: <263375.rc1372193428@nixpkgs.nixlore.dev>
In-Reply-To: <263375.patch.88d736df69da@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.patch.88d736df69da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1372193428
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/benchexec.nix b/nixos/modules/programs/benchexec.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +let
> +  cfg = config.programs.benchexec;
> +  opt = options.programs.benchexec;
> +in
> +{
> +  options.programs.benchexec = {
> +    enable = lib.options.mkEnableOption "BenchExec";

I believe `lib.options` is a bit overkill. Almost everything under lib (except for a few namespaces like `types`, not to clash with the inner namespaces) are also namespaced directly under `lib`. It's fine to write `lib.mkEnableOption` and `lib.mkOption`, etc.

```suggestion
    enable = lib.mkEnableOption "BenchExec";
```
