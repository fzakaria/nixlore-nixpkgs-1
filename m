From: "danjujan" <danjujan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: let script options accept scripts as strings
Date: Thu, 24 Oct 2024 10:20:54 +0000
Message-ID: <344644.rc1814708180@nixpkgs.nixlore.dev>
In-Reply-To: <344644.rc1788637994@nixpkgs.nixlore.dev>
References: <344644@nixpkgs.nixlore.dev> <344644.rc1788637994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344644#discussion_r1814708180
X-GitHub-Login: danjujan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -499,29 +499,29 @@ in {
>              '';
>            };
>            preGetSourcesScript = mkOption {
> -            type = types.nullOr types.path;
> +            type = types.nullOr (types.either types.str types.path);

@SuperSandro2000 I wonder if you wanted to suggest `type = types.nullOr types.str;` as `type = types.nullOr types.path;` is the current type already. So I tested setting the type to just `str`. That resulted in this error when setting a valid path
```nix
  preBuildScript = pkgs.writeScript "setup-container" ''echo Hello'';
«error: A definition for option `services.gitlab-runner.services.nix.preBuildScript' is not of type `null or string'. Definition values:
- In `/nix/store/cx36lz9m7vv8qznmvxkzg2bs4hlgpqgf-source#@work/services/gitlab-runner.nix': <derivation setup-container>»;
```
So apparently a valid path is not always a valid string and `types.either types.str types.path` is the only way to go.
