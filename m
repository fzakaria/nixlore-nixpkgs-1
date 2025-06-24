From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Tue, 24 Jun 2025 15:34:10 +0000
Message-ID: <416148.rc2164338396@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2164333731@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2164333731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2164338396
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,567 @@
> [...]
> +            ];
> +            ExecStartPre = utils.escapeSystemdExecArgs [
> +              (lib.getExe pkgs.nodejs_22)
> +              "${pkgs.fosrl-pangolin}/dist/migrations.mjs"
> +            ];
> +            ExecStart = utils.escapeSystemdExecArgs [
> +              (lib.getExe pkgs.nodejs_22)
> +              "${pkgs.fosrl-pangolin}/dist/server.mjs"

Yeaaa, that would do it.
