From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tinygrad: init at 0.8.0
Date: Fri, 23 Feb 2024 11:30:23 +0000
Message-ID: <287914.rc1500537613@nixpkgs.nixlore.dev>
In-Reply-To: <287914.patch.24833cd162ba@nixpkgs.nixlore.dev>
References: <287914@nixpkgs.nixlore.dev> <287914.patch.24833cd162ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287914#discussion_r1500537613
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  ];
> +
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  disabledTests = [
> +    # Require internet access

A note for future: for small, compact, and reusable things like MNIST, maybe would could actually add a FOD. If we ever do, we probably want to expose it somewhere as an attribute so we can use it other derivations. A subject for a separate discussion really
