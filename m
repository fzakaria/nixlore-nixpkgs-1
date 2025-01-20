From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-nuke: 2.25.0 -> 3.44.0
Date: Mon, 20 Jan 2025 12:46:24 +0000
Message-ID: <374286.rc1922352190@nixpkgs.nixlore.dev>
In-Reply-To: <374286.patch.7b23fdcdd70e@nixpkgs.nixlore.dev>
References: <374286@nixpkgs.nixlore.dev> <374286.patch.7b23fdcdd70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374286#discussion_r1922352190
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-nuke/package.nix b/pkgs/by-name/aw/aws-nuke/package.nix
> @@ -42,12 +42,12 @@ buildGoModule rec {
> [...]
> -    maintainers = with maintainers; [ grahamc ];
> +  meta = {
> +    description = "Remove all the resources from an AWS account";
> +    homepage = "https://github.com/ekristen/aws-nuke";
> +    changelog = "https://github.com/ekristen/aws-nuke/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ grahamc ];
>      mainProgram = "aws-nuke";

```suggestion
    mainProgram = "aws-nuke";
    # fork/exec exe/mockgen: exec format error
    # resources/autoscaling_mock_test.go:1: running "../mocks/generate_mocks.sh": exit status 1
    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
```
Cross is broken due to use of mockgen.
