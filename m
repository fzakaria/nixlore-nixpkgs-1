From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Sat, 26 Apr 2025 17:19:56 +0000
Message-ID: <399627.rc2061497051@nixpkgs.nixlore.dev>
In-Reply-To: <399627.patch.c8f4df349c07@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.patch.c8f4df349c07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2061497051
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/livekit.nix b/nixos/tests/networking/livekit.nix
> @@ -0,0 +1,24 @@
> [...]
> +      settings.port = 8000;
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("livekit.service")
> +    machine.succeed("curl 127.0.0.1:8000 -L --fail")
> +  '';

Looks like this is failing. I think we should wait for the open port before curling it.

```
vm-test-run-livekit> (finished: waiting for unit livekit.service, in 23.50 seconds)
vm-test-run-livekit> machine: must succeed: curl 127.0.0.1:8000 -L --fail
vm-test-run-livekit> machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
vm-test-run-livekit> machine #                                  Dload  Upload   Total   Spent    Left  Speed
vm-test-run-livekit> machine #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
vm-test-run-livekit> machine # curl: (7) Failed to connect to 127.0.0.1 port 8000 after 49 ms: Could not connect to server
