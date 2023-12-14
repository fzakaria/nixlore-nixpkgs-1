From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-gate: init at 0.11.3
Date: Thu, 14 Dec 2023 11:40:49 +0000
Message-ID: <273562.rc1426607755@nixpkgs.nixlore.dev>
In-Reply-To: <273562@nixpkgs.nixlore.dev>
References: <273562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273562#discussion_r1426607755
X-GitHub-Login: aszlig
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

That's probably a good idea if you don't want to maintain `unix-ar`. When looking at the `aws-gate` source, it seems that the whole `aws_gate.bootstrap` module only is used in tests and for invoking the `bootstrap` function here:

https://github.com/xen0l/aws-gate/blob/52f7281af2805e28d44ee3906b14d48acb5201fb/aws_gate/cli.py#L271

So in theory, it should be possible to just remove the whole `bootstrap` subcommand from the `ArgumentParser` and remove all related modules (and tests) and it should work fine.
