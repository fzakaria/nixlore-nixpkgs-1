From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/espanso: provide required capabilities for espanso-wayland
Date: Mon, 20 Oct 2025 21:49:02 +0000
Message-ID: <423931.r3358047424@nixpkgs.nixlore.dev>
In-Reply-To: <423931@nixpkgs.nixlore.dev>
References: <423931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423931#pullrequestreview-3358047424
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I gave this a try. I haven't been using espanso actively for a while, but it was already working for me on Hyprland with with the home-manager module. I do indeed see:

```
Oct 20 23:40:16 nac44250 espanso[29696]: 23:40:16 [worker(29696)] [WARN] EVDEV backend is being used, but without enabling linux capabilities.
Oct 20 23:40:16 nac44250 espanso[29696]: 23:40:16 [worker(29696)] [INFO] monitoring the status of the daemon process
Oct 20 23:40:16 nac44250 espanso[29696]: 23:40:16 [worker(29696)] [WARN]   Although you CAN run espanso EVDEV backend as root, it's not recommended due
Oct 20 23:40:16 nac44250 espanso[29696]: 23:40:16 [worker(29696)] [WARN]   to security reasons. Espanso supports linux capabilities to limit the attack surface
Oct 20 23:40:16 nac44250 espanso[29696]: 23:40:16 [worker(29696)] [WARN]   area by only leveraging on the CAP_DAC_OVERRIDE capability (needed to work with
Oct 20 23:40:16 nac44250 espanso[29696]: 23:40:16 [worker(29696)] [WARN]   /dev/input/* devices to detect and inject text) and disabling it as soon as the
Oct 20 23:40:16 nac44250 espanso[29696]: 23:40:16 [worker(29696)] [WARN]   initial setup is completed.
```

I can confirm that when I have in `configuration.nix`:

```
  services.espanso = {
    enable = true;
    package = pkgs.espanso-wayland;
  };
```

Now the log shows: `using EVDEVInjector` without the errors.
So to me this PR seems like an improvement already. It avoids the errors. Merging makes sense.

I am wondering: is this only usable for `espanso-wayland`? Why not always create the wrapper, regardless of `package == espanso-wayland`?

Reviewed-by: bobvanderlinden <bobvanderlinden@users.noreply.github.com>
