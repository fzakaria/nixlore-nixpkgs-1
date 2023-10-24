From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Tue, 24 Oct 2023 21:40:18 +0000
Message-ID: <263188.rc1370845590@nixpkgs.nixlore.dev>
In-Reply-To: <263188.rc1370762903@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.rc1370762903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1370845590
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
> @@ -0,0 +1,101 @@
> [...]
> +            "--port ${toString cfg.port}"} \
> +          ${optionalString (cfg.cookie != null)
> +            "--cookie ${cfg.cookie}"} \
> +          ${optionalString (cfg.address != null)
> +            "--ip ${cfg.address}"} \
> +        '';
> +      };
> +      path = [ pkgs.bash ];

I found the offending code in Erlang.  One of the monitors calls `df`: https://github.com/erlang/otp/blob/95de10042b9492f0414793e9217711c5a4d19504/lib/os_mon/src/disksup.erl#L288

Specifically, it calls it with an invocation like: `(/bin/df -lk -x squashfs PATH \n) </dev/null; echo  "^M"\n`.

My Erlang's very rusty, but I think this then runs in a `sh` shell: https://github.com/erlang/otp/blob/95de10042b9492f0414793e9217711c5a4d19504/lib/os_mon/src/disksup.erl#L242C1-L242C1

So, I guess what we really need is for a call to `sh` (without any path) to work.  Adding `bash` to the environment achieves this.
