From: "Brisingr05" <Brisingr05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 20 Oct 2024 05:02:32 +0000
Message-ID: <348193.rc1807641978@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1807489223@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1807489223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1807641978
X-GitHub-Login: Brisingr05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,76 @@
> [...]
> +        };
> +      }
> +
> +      (lib.mkIf cfg.polkitAgent.enable {
> +        systemd = {
> +          packages = [ pkgs.libsForQt5.polkit-kde-agent ];
> +          user.services.plasma-polkit-agent = {
> +            wantedBy = [ "niri.service" ];

Doesn't seem to work for me. I get this error:
```
$ systemctl --user status plasma-polkit-agent
× plasma-polkit-agent.service - KDE PolicyKit Authentication Agent
     Loaded: loaded (/etc/systemd/user/plasma-polkit-agent.service; enabled; preset: ignored)
    Drop-In: /nix/store/ps3kvlqma8n07gpi9nm6fmmlzp6lpyk5-user-units/plasma-polkit-agent.service.d
             └─overrides.conf
     Active: failed (Result: signal) since Sun 2024-10-20 10:16:54 IST; 6s ago
 Invocation: 1c9ccc875c984ae88957a661a1fe6ded
    Process: 1869 ExecStart=/nix/store/kz54544macmpaddfv871cq7ia8sl3icf-polkit-kde-agent-1-5.27.11/libexec/polkit-kde-authentication-agent-1 (code=killed, signal=ABRT)
   Main PID: 1869 (code=killed, signal=ABRT)

Oct 20 10:16:54 hpaio systemd[1663]: Failed to start KDE PolicyKit Authentication Agent.
Oct 20 10:16:54 hpaio systemd[1663]: plasma-polkit-agent.service: Scheduled restart job, restart counter is at 5.
Oct 20 10:16:54 hpaio systemd[1663]: plasma-polkit-agent.service: Start request repeated too quickly.
Oct 20 10:16:54 hpaio systemd[1663]: plasma-polkit-agent.service: Failed with result 'signal'.
Oct 20 10:16:54 hpaio systemd[1663]: Failed to start KDE PolicyKit Authentication Agent.
```

Adding `after = [ "niri.service" ]` fixes it, as it's needed for correct ordering. See my comment https://github.com/sodiboo/niri-flake/issues/348#issuecomment-2364304314 in the niri-flake repo.
