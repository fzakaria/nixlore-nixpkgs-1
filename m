From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/actual: init at 24.10.1
Date: Fri, 11 Oct 2024 07:07:05 +0000
Message-ID: <347825.rc1796516361@nixpkgs.nixlore.dev>
In-Reply-To: <347825.patch.93af2d0523f4@nixpkgs.nixlore.dev>
References: <347825@nixpkgs.nixlore.dev> <347825.patch.93af2d0523f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347825#discussion_r1796516361
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/actual.nix b/nixos/modules/services/web-apps/actual.nix
> @@ -0,0 +1,154 @@
> [...]
> +    systemd.services.actual = {
> +      description = "Actual server, a local-first personal finance app";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment.ACTUAL_CONFIG_PATH = configFile;
> +      serviceConfig = {
> +        ExecStart = getExe cfg.package;
> +        User = cfg.user;

Any reason why we're not using Dynamic User? I don't think the program will have a great amount of data.
