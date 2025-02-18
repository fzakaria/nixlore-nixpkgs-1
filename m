From: "alinarielle" <alinarielle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synapse-auto-compressor: init
Date: Tue, 18 Feb 2025 20:03:02 +0000
Message-ID: <383168.rc1960515274@nixpkgs.nixlore.dev>
In-Reply-To: <383168.r2624874300@nixpkgs.nixlore.dev>
References: <383168@nixpkgs.nixlore.dev> <383168.r2624874300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383168#discussion_r1960515274
X-GitHub-Login: alinarielle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/rust-synapse-state-compress.nix b/nixos/modules/services/matrix/rust-synapse-state-compress.nix
> @@ -0,0 +1,109 @@
> [...]
> +    requires = "postgresql.service";
> +    path = [ cfg.package ];
> +    inherit (cfg) startAt;
> +    serviceConfig = {
> +      Type = "oneshot";
> +      DynamicUser = true;
> +      PrivateTmp = true;
> +      ExecStart = "${bin} -p ${cfg.postgres_url} -c ${cfg.settings.chunk_size} -n ${cfg.settings.chunks_to_compress}";

it is preferable to build commands as a list with `utils.escapeSystemdExecArgs` to ensure the correct tokenization and leave concatenation and escaping to a helper function
