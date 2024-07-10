From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Feat/add syslog capabilities 4 opentelemetry collector
Date: Wed, 10 Jul 2024 21:28:37 +0000
Message-ID: <326068.rc1673049542@nixpkgs.nixlore.dev>
In-Reply-To: <326068.patch.4e3c5fb7137f@nixpkgs.nixlore.dev>
References: <326068@nixpkgs.nixlore.dev> <326068.patch.4e3c5fb7137f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326068#discussion_r1673049542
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

not related to this PR at all but shouldn't that be

```suggestion
          WorkingDirectory = "%S/opentelemetry-collector";
```

instead?
