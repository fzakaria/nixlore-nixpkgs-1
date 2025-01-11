From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wyoming-faster-whisper: remove ProcSubset protection
Date: Sat, 11 Jan 2025 10:58:46 +0000
Message-ID: <372898.rc1911964567@nixpkgs.nixlore.dev>
In-Reply-To: <372898.patch.d9ff154b7467@nixpkgs.nixlore.dev>
References: <372898@nixpkgs.nixlore.dev> <372898.patch.d9ff154b7467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372898#discussion_r1911964567
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
> @@ -272,8 +272,6 @@ in
>              ProtectKernelModules = true;
>              ProtectKernelTunables = true;
>              ProtectControlGroups = true;
> -            ProtectProc = "invisible";

As documented in https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#ProtectProc=, `ProtectProc` only limits access *to other processes*, not to *non-process files* like `/proc/cpuinfo`. I believe you should be able to get away just dropping the `ProcSubset` definition.
