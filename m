From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Squid: 6.13 -> 7.0.1
Date: Mon, 03 Mar 2025 21:04:33 +0000
Message-ID: <384972.rc1978192429@nixpkgs.nixlore.dev>
In-Reply-To: <384972.patch.019f100d178c@nixpkgs.nixlore.dev>
References: <384972@nixpkgs.nixlore.dev> <384972.patch.019f100d178c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384972#discussion_r1978192429
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/squid.nix b/nixos/tests/squid.nix
> @@ -160,6 +171,8 @@ import ./make-test-python.nix (
>              client.fail('[[ `timeout 3 curl http://${serverIp}` ]]')
>              # ... but can with the proxy
>              client.succeed('[[ `timeout 3 curl --proxy http://${proxyInternalIp}:3128 http://${serverIp}` == "server" ]]')
> +            # and cannot from the server
> +            server.fail('[[ `timeout 3 curl http://${clientIp}` ]]')

```suggestion
            server.fail('[[ `timeout 3 curl --proxy http://${proxyExternalIp}:3128 http://${clientIp}` ]]')
```
