From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udp-over-tcp: init at 0.4.0 (+ nixos/udp-over-tcp)
Date: Sun, 12 Oct 2025 20:52:57 +0000
Message-ID: <418826.rc2424893406@nixpkgs.nixlore.dev>
In-Reply-To: <418826.rc2424609961@nixpkgs.nixlore.dev>
References: <418826@nixpkgs.nixlore.dev> <418826.rc2424609961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418826#discussion_r2424893406
X-GitHub-Login: timschumi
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

That sounds horrible to maintain, wouldn't we then be writing something like the following?

```nix
flatten (zipListsWith lib.optionals ([
  (conf.recvBufferSize != null)
  (conf.sendBufferSize != null)
  (conf.recvTimeout != null)
  (conf.fwmark != null)
  conf.nodelay
]) ([
  [ "--recv-buffer" conf.recvBufferSize ]
  [ "--send-buffer" conf.sendBufferSize ]
  [ "--tcp-recv-timeout" conf.recvTimeout ]
  [ "--fwmark" conf.fwmark ]
  [ "--nodelay" ]
]))
```

I don't see any approach, formatting, or wrapping where this would somehow turn out better than what exists already.
