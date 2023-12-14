From: "tirimia" <tirimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-gate: init at 0.11.3
Date: Thu, 14 Dec 2023 20:27:30 +0000
Message-ID: <273562.rc1427236589@nixpkgs.nixlore.dev>
In-Reply-To: <273562.rc1426607755@nixpkgs.nixlore.dev>
References: <273562@nixpkgs.nixlore.dev> <273562.rc1426607755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273562#discussion_r1427236589
X-GitHub-Login: tirimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aws-gate/default.nix b/pkgs/tools/admin/aws-gate/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    pkgs.ssm-session-manager-plugin
> +    marshmallow
> +    requests
> +    boto3
> +    pyyaml
> +    wrapt
> +    cryptography
> +    # Should probably patch out the bootstrap command that requires this dependency as we bundle the session manager plugin anyway

Got that working and in the process also found that the `requests` dependency could also be removed if no bootstrapping is needed 🥳
