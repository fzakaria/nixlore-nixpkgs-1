From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Sat, 26 Apr 2025 16:08:11 +0000
Message-ID: <399627.rc2061420159@nixpkgs.nixlore.dev>
In-Reply-To: <399627.rc2061249346@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.rc2061249346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2061420159
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/lk-jwt-service.nix b/nixos/tests/matrix/lk-jwt-service.nix
> @@ -0,0 +1,25 @@
> [...]
> +      livekitUrl = "wss://127.0.0.1:8100";
> +      port = 8000;
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("lk-jwt-service.service")
> +    machine.succeed("curl 127.0.0.1:8000/sfu/get")

To be clear, this is a correctness issue. Curl without `--fail` will not return useful exit codes for `succeed` to register a failure.
