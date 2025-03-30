From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soarca: init at 1.1.0-beta-1-unstable-2024-12-19
Date: Sun, 30 Mar 2025 20:18:35 +0000
Message-ID: <367485.rc2020243816@nixpkgs.nixlore.dev>
In-Reply-To: <367485.patch.05ec7abf6fc9@nixpkgs.nixlore.dev>
References: <367485@nixpkgs.nixlore.dev> <367485.patch.05ec7abf6fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367485#discussion_r2020243816
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/soarca.nix b/nixos/tests/soarca.nix
> @@ -0,0 +1,22 @@
> [...]
> +    testScript = ''
> +      machine.wait_for_unit("soarca.service")
> +      machine.wait_for_open_port(8475)
> +
> +      machine.succeed("curl --fail http://localhost:8475/status/ping | grep 'pong'")
> +    '';
> +  }
> +)

```suggestion
```
