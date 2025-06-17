From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage_2: init at 2.0.0, move tests to runTest
Date: Tue, 17 Jun 2025 18:30:02 +0000
Message-ID: <417549.rc2152913574@nixpkgs.nixlore.dev>
In-Reply-To: <417549.patch.b9700f766a10@nixpkgs.nixlore.dev>
References: <417549@nixpkgs.nixlore.dev> <417549.patch.b9700f766a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417549#discussion_r2152913574
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/garage/basic.nix b/nixos/tests/garage/basic.nix
> @@ -1,106 +1,40 @@
> [...]
> +          {
> +            replication_factor = 1;
> +            consistency_mode = "consistent";
> +          }
> +        else
> +          {
> +            replication_mode = "none";
> +          };

We could just use replication_factor and consistency_mode here. It's supported by v1 as well as v2.
Only the 0.x versions need the replication_mode.
But of course having it is one way to "document" how to do such changes in the future.
