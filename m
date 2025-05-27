From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: allow to provide CSV files
Date: Tue, 27 May 2025 11:58:12 +0000
Message-ID: <401840.rc2108994990@nixpkgs.nixlore.dev>
In-Reply-To: <401840.rc2108724914@nixpkgs.nixlore.dev>
References: <401840@nixpkgs.nixlore.dev> <401840.rc2108724914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401840#discussion_r2108994990
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -11,6 +11,10 @@
>        [ "virtualisation" "containers" "cdi" "dynamic" "nvidia" "enable" ]
>        [ "hardware" "nvidia-container-toolkit" "enable" ]
>      )
> +    (lib.mkRenamedOptionModule
> +      [ "hardware" "nvidia-container-toolkit" "suppressNvidiaDriverAssertion" ]
> +      [ "hardware" "nvidia-container-toolkit" "suppress-nvidia-driver-assertion" ]

Yeah, it's a NixOS thing exclusively, related to Windows, because on WSL drivers are provided in a different way.

This change was because I (mistakenly?) used kebab case:
  - `mount-nvidia-executables`: NixOS only
  - `device-name-strategy`: upstream flag
  - `mount-nvidia-docker-1-directories`: NixOS only
  - `mounts`: NixOS only
    - Contains:
      - `hostPath`
      - `containerPath`
      - `mountOptions`

Being `suppressNvidiaDriverAssertion` the one off (at the top-level) I thought in renaming it to `suppress-nvidia-driver-assertion` to be consistent with the rest of the top-level options, but in terms of naming it's a bit of a mess right now to be honest.

I have to read about the `settings` pattern, I'm not familiar with it.
