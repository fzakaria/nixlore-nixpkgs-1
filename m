From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/opentelemetry-collector: use systemd service script option
Date: Sat, 18 Oct 2025 06:17:37 +0000
Message-ID: <395925.rc2441639609@nixpkgs.nixlore.dev>
In-Reply-To: <395925.patch.015b25f6b8e1@nixpkgs.nixlore.dev>
References: <395925@nixpkgs.nixlore.dev> <395925.patch.015b25f6b8e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395925#discussion_r2441639609
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/opentelemetry-collector.nix b/nixos/modules/services/monitoring/opentelemetry-collector.nix
> @@ -60,29 +60,29 @@ in
> [...]
> -          WorkingDirectory = "%S/opentelemetry-collector";
> -          StateDirectory = "opentelemetry-collector";
> -          SupplementaryGroups = [
> -            # allow to read the systemd journal for opentelemetry-collector
> -            "systemd-journal"
> -          ];
> -        };
> +        "${getExe opentelemetry-collector} --config=file:${conf} $1";

I don't see how this would work. The command ends up being written into a bash wrapper that gets written to `ExecStart` instead of the command being placed there directly. If you could append arguments behind that script in `ExecStart` via some flag in `systemctl`, it would be the same as if you appended those arguments directly to the command, no? Or am I missing something?
