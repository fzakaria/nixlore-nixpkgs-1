From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Thu, 22 Feb 2024 13:13:26 +0000
Message-ID: <281331.rc1499222561@nixpkgs.nixlore.dev>
In-Reply-To: <281331.rc1490164393@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.rc1490164393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1499222561
X-GitHub-Login: Radvendii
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

I'd love if `redeploy` could be put in the python driver. It could maybe be more powerful in that case, since it could also deploy new machines / power off ones that have been decommissioned.

But I'm not sure how that's possible. The python driver only has access to the configuration that existed at the time it was spun up. The whole point is that we then reconfigure the machines, and while the old driver is still running, redeploy the new configurations.
