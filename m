From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Feat/add syslog capabilities 4 opentelemetry collector
Date: Wed, 10 Jul 2024 21:51:13 +0000
Message-ID: <326068.rc1673094125@nixpkgs.nixlore.dev>
In-Reply-To: <326068.rc1673049542@nixpkgs.nixlore.dev>
References: <326068@nixpkgs.nixlore.dev> <326068.rc1673049542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326068#discussion_r1673094125
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/opentelemetry-collector.nix b/nixos/modules/services/monitoring/opentelemetry-collector.nix
> @@ -48,21 +49,27 @@ in {
> [...]
> +        {
> +          ExecStart = "${getExe opentelemetry-collector} --config=file:${conf}";
> +          DynamicUser = true;
> +          Restart = "always";
> +          ProtectSystem = "full";
> +          DevicePolicy = "closed";
> +          NoNewPrivileges = true;
> +          WorkingDirectory = "/var/lib/opentelemetry-collector";

i'm not sure i follow... it is difficult to spot your change now

i think you should either drop the formatting or put in separate commit - what part of contributing guidelines are you referencing?
