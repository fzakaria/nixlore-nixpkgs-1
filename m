From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Tue, 17 Jun 2025 20:59:50 +0000
Message-ID: <416148.rc2153161006@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2153161006
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,558 @@
> [...]
> +            PrivateMounts = true;
> +            ProtectKernelTunables = true;
> +            ProtectKernelModules = true;
> +            ProtectKernelLogs = true;
> +            ProtectControlGroups = true;
> +            LockPersonality = true;
> +            RestrictRealtime = true;
> +            ProtectClock = true;

```suggestion
            ProtectClock = true;
            ProtectProc = "hidden";
            ProtectHostname = true;
            NoNewPrivileges = true;
            RestrictSUIDSGID = true;
```
Pangolin and gerbil shouldn't need to access other processes, change the hostname, or create SUID/SGID binaries.
