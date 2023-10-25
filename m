From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 25 Oct 2023 19:03:58 +0000
Message-ID: <263375.rc1372205842@nixpkgs.nixlore.dev>
In-Reply-To: <263375.patch.1dd4d2283e09@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.patch.1dd4d2283e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1372205842
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/pqos-wrapper.nix b/nixos/modules/programs/pqos-wrapper.nix
> @@ -0,0 +1,29 @@
> [...]
> +, lib
> +, pkgs
> +, ...
> +}: {
> +  options.programs.pqos-wrapper = with lib.options; {
> +    enable = mkEnableOption "pqos-wrapper";
> +    package = mkPackageOption pkgs "pqos-wrapper" { };
> +  };

```suggestion
  options.programs.pqos-wrapper = {
    enable = lib.mkEnableOption "pqos-wrapper";
    package = lib.mkPackageOption pkgs "pqos-wrapper" { };
  };
```
