From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sun, 16 Feb 2025 18:44:05 +0000
Message-ID: <378705.rc1957388411@nixpkgs.nixlore.dev>
In-Reply-To: <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev> <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#discussion_r1957388411
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/webserver.nix b/nixos/tests/acme/webserver.nix
> @@ -0,0 +1,163 @@
> [...]
> +
> +    acme.start()
> +    acme.succeed("systemctl is-system-running --wait")
> +    acme.wait_for_open_port(443)
> +
> +    with subtest("Acquire a cert through a proxied lego"):
> +        webserver.start()
> +        webserver.succeed("systemctl is-system-running --wait")

```suggestion
        wait_for_running(webserver)
```
