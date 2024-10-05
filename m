From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: let script options accept scripts as strings
Date: Sat, 05 Oct 2024 15:58:16 +0000
Message-ID: <344644.rc1788637994@nixpkgs.nixlore.dev>
In-Reply-To: <344644.patch.aa6ef8e22bab@nixpkgs.nixlore.dev>
References: <344644@nixpkgs.nixlore.dev> <344644.patch.aa6ef8e22bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344644#discussion_r1788637994
X-GitHub-Login: SuperSandro2000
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

Isn't a valid path always a valid string? So we could just do

```suggestion
            type = types.nullOr types.path;
```
