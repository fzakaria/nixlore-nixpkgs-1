From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttyd: add test & use systemd LoadCredential
Date: Sat, 20 Jan 2024 19:26:02 +0000
Message-ID: <281904.rc1460625086@nixpkgs.nixlore.dev>
In-Reply-To: <281904.patch.c34493d7c0a1@nixpkgs.nixlore.dev>
References: <281904@nixpkgs.nixlore.dev> <281904.patch.c34493d7c0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281904#discussion_r1460625086
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-servers/ttyd.nix b/nixos/tests/web-servers/ttyd.nix
> @@ -0,0 +1,20 @@
> [...]
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("multi-user.target")
> +    machine.wait_for_open_port(7681)
> +    response = machine.succeed("curl -vvv -u foo:bar -s -H 'Host: ttyd' http://127.0.0.1:7681/")
> +    print(response[0:1000])

```suggestion
```

Suppose this is for debugging, please drop it.
