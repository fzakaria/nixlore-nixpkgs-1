From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: 2.320.0 -> 2.321.0
Date: Sun, 17 Nov 2024 23:22:28 +0000
Message-ID: <356300.rc1845692868@nixpkgs.nixlore.dev>
In-Reply-To: <356300.rc1845636083@nixpkgs.nixlore.dev>
References: <356300@nixpkgs.nixlore.dev> <356300.rc1845636083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356300#discussion_r1845692868
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
> @@ -80,19 +80,16 @@ buildDotnetModule rec {
> [...]
> -    + lib.optionalString (nodeRuntimes == [ "node20" ]) ''
> -      substituteInPlace src/Runner.Common/Util/NodeUtil.cs \
> -        --replace-fail '_defaultNodeVersion = "node16"' '_defaultNodeVersion = "node20"'
> -    '';
> +  postPatch = ''
> +    # Ignore changes to src/Runner.Sdk/BuildConstants.cs
> +    substituteInPlace src/dir.proj \
> +      --replace 'git update-index --assume-unchanged ./Runner.Sdk/BuildConstants.cs' \

I didn't actually change these lines, and there are plenty places in this file with `--replace`, but ok, I fixed this one instance.
