From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Wed, 14 Feb 2024 22:56:13 +0000
Message-ID: <281331.rc1490164393@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1490164393
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/interactive.nix b/nixos/lib/testing/interactive.nix
> @@ -1,6 +1,97 @@
> [...]
> +        in
> +          toString sshFwd.host.port
> +        }
> +    Host * !redeploy_jumphost
> +      ProxyJump redeploy_jumphost
> +  '';
> +
> +  redeploy = hostPkgs.writeShellScriptBin "redeploy" ''

I *think* I'd prefer for this to be implemented in the (python) driver instead, but I'll defer to @tfc.
