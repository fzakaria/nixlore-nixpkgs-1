From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wyoming-faster-whisper: remove ProcSubset protection
Date: Mon, 13 Jan 2025 12:36:49 +0000
Message-ID: <372898.rc1913127147@nixpkgs.nixlore.dev>
In-Reply-To: <372898.rc1911964567@nixpkgs.nixlore.dev>
References: <372898@nixpkgs.nixlore.dev> <372898.rc1911964567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372898#discussion_r1913127147
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
> @@ -272,8 +272,6 @@ in
>              ProtectKernelModules = true;
>              ProtectKernelTunables = true;
>              ProtectControlGroups = true;
> -            ProtectProc = "invisible";

Please restore the line, set the value to `all` and add a comment, why we need this.
