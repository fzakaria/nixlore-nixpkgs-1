From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udp-over-tcp: init at 0.4.0 (+ nixos/udp-over-tcp)
Date: Sun, 12 Oct 2025 17:07:32 +0000
Message-ID: <418826.rc2424609961@nixpkgs.nixlore.dev>
In-Reply-To: <418826.patch.b5fff63550c8@nixpkgs.nixlore.dev>
References: <418826@nixpkgs.nixlore.dev> <418826.patch.b5fff63550c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418826#discussion_r2424609961
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/udp-over-tcp.nix b/nixos/modules/services/networking/udp-over-tcp.nix
> @@ -0,0 +1,199 @@
> [...]
> +        ExecStart = "${lib.getExe' cfg.package type} " + lib.escapeShellArgs (buildCmdline listen conf);
> +      };
> +    };
> +  };
> +
> +  buildCommonCmdline =
> +    listen: conf:
> +    lib.optionals (conf.recvBufferSize != null) [

Maybe consider using `zipListsWith` with a list of conditions and a list of lists on the other side. And you supply a lambda that returns the optional list.
