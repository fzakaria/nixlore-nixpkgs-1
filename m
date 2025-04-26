From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Sat, 26 Apr 2025 17:57:23 +0000
Message-ID: <399627.rc2061520334@nixpkgs.nixlore.dev>
In-Reply-To: <399627.rc2061497051@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.rc2061497051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2061520334
X-GitHub-Login: Henry-Hiles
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

Oh yeah I got it to fail. Happens rarely here. If you let me know how to wait, I'll do that.
