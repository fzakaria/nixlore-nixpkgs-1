From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Sun, 29 Oct 2023 15:04:01 +0000
Message-ID: <263188.rc1375454285@nixpkgs.nixlore.dev>
In-Reply-To: <263188.rc1375446602@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.rc1375446602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1375454285
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +    port = mkOption {
> +      type = with types; nullOr port;
> +      default = 8080;
> +      description = "The port to start the web application on.";
> +    };
> +
> +    cookie = mkOption {

The Erlang magic cookie isn't meant to be a security feature, so it doesn't need to be secret.  Per [the manual](https://www.erlang.org/doc/reference_manual/distributed.html#security):

> "Security" here does not mean cryptographically secure, but rather security against accidental misuse, such as preventing a node from connecting to a cluster with which it is not intended to communicate.

That said, fewer explicit options sounds like less maintenance work and more future-proofing, so I'll do this.
