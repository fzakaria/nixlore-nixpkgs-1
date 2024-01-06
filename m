From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-cpp: init
Date: Sat, 06 Jan 2024 18:44:43 +0000
Message-ID: <278536.rc1443823789@nixpkgs.nixlore.dev>
In-Reply-To: <278536.rc1443671065@nixpkgs.nixlore.dev>
References: <278536@nixpkgs.nixlore.dev> <278536.rc1443671065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278536#discussion_r1443823789
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
> @@ -0,0 +1,115 @@
> [...]
> +      description = "LLaMA C++ server";
> +      after = ["network.target"];
> +      wantedBy = ["multi-user.target"];
> +
> +      serviceConfig = {
> +        Type = "idle";
> +        KillSignal = "SIGINT";
> +        ExecStart = "${cfg.package}/bin/llama-cpp-server --log-disable --host ${cfg.host} --port ${builtins.toString cfg.port} -m ${cfg.model} ${utils.escapeSystemdExecArgs cfg.extraFlags}";

`--log-disable` is a bit of a misnomer here.  It disables logging to a file, and instead logs to stdout which gets captured by the journal.
