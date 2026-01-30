From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Fri, 30 Jan 2026 16:01:51 +0000
Message-ID: <411771.rc2746933187@nixpkgs.nixlore.dev>
In-Reply-To: <411771.rc2533008705@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.rc2533008705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2746933187
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/perses.nix b/nixos/tests/perses.nix
> @@ -0,0 +1,25 @@
> [...]
> +    with subtest("Perses starts"):
> +        machine.wait_for_unit("perses.service")
> +        machine.wait_for_open_port(8080)
> +        machine.succeed("percli login http://127.0.0.1:8080")
> +        machine.succeed("percli version")
> +        machine.succeed("percli config")
> +        machine.succeed("percli plugin list | grep 'Prometheus'")
> +  '';

I'll give it a try
