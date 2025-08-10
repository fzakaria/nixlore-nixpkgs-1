From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Sun, 10 Aug 2025 18:02:37 +0000
Message-ID: <424188.rc2265383015@nixpkgs.nixlore.dev>
In-Reply-To: <424188.rc2234104751@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.rc2234104751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2265383015
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rustical.nix b/nixos/tests/rustical.nix
> @@ -0,0 +1,20 @@
> [...]
> +    };
> +
> +  testScript = ''
> +    start_all()
> +
> +    machine.wait_for_unit("rustical.service")
> +    machine.wait_for_open_port(4000)
> +    machine.succeed("curl --fail http://localhost:4000")

I think a http://localhost:4000/version or http://localhost:4000/healthcheck or grep for something in the response that indicates success, other than a simple 200. But I think its fine if such a thing doesn't exist.
