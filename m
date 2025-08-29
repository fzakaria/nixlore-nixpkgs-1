From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Fri, 29 Aug 2025 08:11:51 +0000
Message-ID: <416148.rc2309496012@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2281192191@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2281192191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2309496012
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pangolin.nix b/nixos/tests/pangolin.nix
> @@ -0,0 +1,248 @@
> [...]
> +
> +    privateHost = {
> +      # TODO, check if this is correct.
> +      # API is unclear on what's what
> +      environment.etc."nixos/secrets/newt.env".text = ''
> +        NEWT_ID=${newtId}
> +        NEWT_SECRET=${secret}
> +      '';

I gave up on using `pangctl`. Instead i can just insert whatever i want into the db :) This also removes the need for the `curl`ing
