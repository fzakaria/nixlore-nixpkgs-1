From: "Dan-Theriault" <Dan-Theriault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor tailscale nginx-auth module
Date: Mon, 18 Mar 2024 23:53:59 +0000
Message-ID: <293954.rc1529475891@nixpkgs.nixlore.dev>
In-Reply-To: <293954.rc1527634265@nixpkgs.nixlore.dev>
References: <293954@nixpkgs.nixlore.dev> <293954.rc1527634265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293954#discussion_r1529475891
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-auth.nix b/nixos/modules/services/networking/tailscale-auth.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +    group = mkOption {
> +      type = types.str;
> +      default = "tailscale-nginx-auth";
> +      description = lib.mdDoc "Group which runs tailscale-nginx-auth";
> +    };
> +
> +    expectedTailnet = mkOption {

My thinking here is that I would like to build other modules layered over this, similar to the nginx module, and it would be convenient to have a universal option for this. I do see it is odd & can remove it to get this merged.
