From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper fix CUDA devices not being detected.
Date: Wed, 08 Nov 2023 10:03:15 +0000
Message-ID: <266167.rc1386321667@nixpkgs.nixlore.dev>
In-Reply-To: <266167.rc1385882966@nixpkgs.nixlore.dev>
References: <266167@nixpkgs.nixlore.dev> <266167.rc1385882966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266167#discussion_r1386321667
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/wyoming/faster-whisper.nix b/nixos/modules/services/audio/wyoming/faster-whisper.nix
> @@ -160,7 +161,6 @@ in
>            DevicePolicy = "closed";
>            LockPersonality = true;
>            MemoryDenyWriteExecute = true;
> -          PrivateDevices = true;

Please restore this line.

> Might be easier to just remove all of the sandboxing except for PrivateDevices and DeviceAllow

Totally, I'm not a fan of polluting the runtime environment with debug flags that tie into strace and capabilities.
