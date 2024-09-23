From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 23 Sep 2024 11:05:31 +0000
Message-ID: <336849.rc1771205761@nixpkgs.nixlore.dev>
In-Reply-To: <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1771205761
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pid-fan-controller.nix b/nixos/modules/services/hardware/pid-fan-controller.nix
> @@ -0,0 +1,190 @@
> [...]
> +        };
> +        I = lib.mkOption {
> +          description = "K_i of PID controller";
> +          type = lib.types.float;
> +        };
> +        D = lib.mkOption {
> +          description = "K_d of PID controller";
> +          type = lib.types.float;

```suggestion
        P = lib.mkOption {
          description = "K_p of the PID controller.";
          type = lib.types.float;
        };
        I = lib.mkOption {
          description = "K_i of the PID controller.";
          type = lib.types.float;
        };
        D = lib.mkOption {
          description = "K_d of the PID controller.";
          type = lib.types.float;
```
Ditto for this. If `K_*` is obvious to users, leave as it is; otherwise, explain it.
