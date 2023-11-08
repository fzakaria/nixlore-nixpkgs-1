From: "techyporcupine" <techyporcupine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper fix CUDA devices not being detected.
Date: Wed, 08 Nov 2023 12:27:55 +0000
Message-ID: <266167.rc1386539030@nixpkgs.nixlore.dev>
In-Reply-To: <266167.rc1385882966@nixpkgs.nixlore.dev>
References: <266167@nixpkgs.nixlore.dev> <266167.rc1385882966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266167#discussion_r1386539030
X-GitHub-Login: techyporcupine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/wyoming/faster-whisper.nix b/nixos/modules/services/audio/wyoming/faster-whisper.nix
> @@ -160,7 +161,6 @@ in
>            DevicePolicy = "closed";
>            LockPersonality = true;
>            MemoryDenyWriteExecute = true;
> -          PrivateDevices = true;

Reading [here](https://www.freedesktop.org/software/systemd/man/latest/systemd.resource-control.html), it looks like PrivateDevices blocks access to all physical devices, but if the DevicePolicy is set to strict, then only devices in DeviceAllow are passed through. Maybe I'm misunderstanding, but that's what I saw. Let me know what you think.
