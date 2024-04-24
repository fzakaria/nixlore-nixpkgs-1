From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] private-gpt: init at 0.5.0
Date: Wed, 24 Apr 2024 17:16:42 +0000
Message-ID: <305586.rc1578252086@nixpkgs.nixlore.dev>
In-Reply-To: <305586.patch.aff1950a3f9f@nixpkgs.nixlore.dev>
References: <305586@nixpkgs.nixlore.dev> <305586.patch.aff1950a3f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305586#discussion_r1578252086
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/private-gpt.nix b/nixos/modules/services/misc/private-gpt.nix
> @@ -0,0 +1,109 @@
> [...]
> +        ExecStart = lib.getExe cfg.package;
> +        WorkingDirectory = cfg.stateDir;
> +        StateDirectory = "private-gpt";
> +        RuntimeDirectory = "private-gpt";
> +        RuntimeDirectoryMode = "0755";
> +        PrivateTmp = true;
> +        DynamicUser = true;
> +      };

Given the average quality of the llm-related software, I think we should start hardening from the get go. A starting point might be: https://github.com/NixOS/nixpkgs/blob/bcd085b433a2db1b0e9f3092261c95d165c6f277/nixos/modules/services/home-automation/wyoming/faster-whisper.nix#L137-L177
