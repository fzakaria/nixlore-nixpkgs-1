From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Mon, 18 Aug 2025 02:57:54 +0000
Message-ID: <416148.rc2281192191@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.d3676c73e5b7@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.d3676c73e5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2281192191
X-GitHub-Login: SigmaSquadron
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

I don't think this is correct. Pangolin returns the Newt ID and Secret from the API, so you need to save the results of the `curl` commands in a file in the `VPS` node, and then copy that data to the `privateHost`.
