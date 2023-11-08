From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper fix CUDA devices not being detected.
Date: Wed, 08 Nov 2023 02:28:27 +0000
Message-ID: <266167.rc1385882966@nixpkgs.nixlore.dev>
In-Reply-To: <266167.patch.545ec9b50e32@nixpkgs.nixlore.dev>
References: <266167@nixpkgs.nixlore.dev> <266167.patch.545ec9b50e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266167#discussion_r1385882966
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/wyoming/faster-whisper.nix b/nixos/modules/services/audio/wyoming/faster-whisper.nix
> @@ -160,7 +161,6 @@ in
>            DevicePolicy = "closed";
>            LockPersonality = true;
>            MemoryDenyWriteExecute = true;
> -          PrivateDevices = true;

Alright, so this was about some of `/dev` not being visible to the process. It would be nice to figure out what it is we're actually missing in `DeviceAllow`.

Maybe instead of `strace ... |& grep /dev/nvidia` we do `strace ... |& grep /dev/`. We could just try editing https://github.com/NixOS/nixpkgs/blob/23a5f1f80dbc198c9a81ed0bea13f6be3b4b3689/nixos/modules/services/audio/wyoming/faster-whisper.nix#L137 directly, but we'd probably need to ughh tell systemd to allow the service to do `strace`. I presume it's something like `CapabilityBoundingSet = [ "CAP_SYS_PTRACE" ]`. Might be easier to just remove all of the sandboxing except for `PrivateDevices` and `DeviceAllow`
