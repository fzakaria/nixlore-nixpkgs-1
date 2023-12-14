From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-gate: init at 0.11.3
Date: Thu, 14 Dec 2023 13:15:36 +0000
Message-ID: <273562.rc1426705317@nixpkgs.nixlore.dev>
In-Reply-To: <273562.rc1426607755@nixpkgs.nixlore.dev>
References: <273562@nixpkgs.nixlore.dev> <273562.rc1426607755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273562#discussion_r1426705317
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

> Still believe the dependency should be removed from `aws-gate` though; do I make a patch to remove the command completely or should I keep the command and have it simply print that the package installed from nixpkgs will always have the plugin?

You mean replacing the command by only printing a message that it's not needed by the Nix package? If yes: that's even better :-)
