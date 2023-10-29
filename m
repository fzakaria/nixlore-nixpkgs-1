From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Sun, 29 Oct 2023 14:40:20 +0000
Message-ID: <263188.rc1375450071@nixpkgs.nixlore.dev>
In-Reply-To: <263188.rc1375444826@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.rc1375444826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1375450071
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
> @@ -0,0 +1,75 @@
> [...]
> +      type = with types; nullOr str;
> +      default = null;
> +      example = "livebook@127.0.0.1";
> +      description = "The name for the app distributed node.";
> +    };
> +
> +    port = mkOption {
> +      type = with types; nullOr port;

Well, it can, but it's a left-over from when there were no defaults.  I'll remove the `nullOr`.
