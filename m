From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper fix CUDA devices not being detected.
Date: Wed, 08 Nov 2023 10:04:34 +0000
Message-ID: <266167.rc1386323499@nixpkgs.nixlore.dev>
In-Reply-To: <266167.patch.545ec9b50e32@nixpkgs.nixlore.dev>
References: <266167@nixpkgs.nixlore.dev> <266167.patch.545ec9b50e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266167#discussion_r1386323499
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/wyoming/faster-whisper.nix b/nixos/modules/services/audio/wyoming/faster-whisper.nix
> @@ -146,6 +146,7 @@ in
>            CapabilityBoundingSet = "";
>            DeviceAllow = if builtins.elem options.device [ "cuda" "auto" ] then [
>              # https://docs.nvidia.com/dgx/pdf/dgx-os-5-user-guide.pdf

```suggestion
            # https://docs.nvidia.com/dgx/pdf/dgx-os-5-user-guide.pdf
            # CUDA not working? Check DeviceAllow and PrivateDevices first!
```
