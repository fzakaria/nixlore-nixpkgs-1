From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: fix stop behavior
Date: Sun, 28 Jul 2024 10:44:22 +0000
Message-ID: <330574.rc1694218710@nixpkgs.nixlore.dev>
In-Reply-To: <330574.patch.b38fd353d4ac@nixpkgs.nixlore.dev>
References: <330574@nixpkgs.nixlore.dev> <330574.patch.b38fd353d4ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330574#discussion_r1694218710
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -128,16 +128,15 @@ in
>          Type = "simple";
>          ExecStart = "${cmd} start";
>          ExecStop = "${cmd} stop";
> +        # Send the signal to the main process so it can clean up its child processes.
> +        KillMode = "mixed";

unifi8 test:
```
server # [   13.307317] systemd[1]: Stopping UniFi controller daemon...
server # [   16.384249] systemd[1]: unifi.service: Killing process 869 (mongod) with signal SIGKILL.
server # [   16.384867] systemd[1]: unifi.service: Failed to kill control group /system.slice/unifi.service, ignoring: Invalid argument
server # [   16.386917] systemd[1]: unifi.service: Deactivated successfully.
server # [   16.387242] systemd[1]: Stopped UniFi controller daemon.
```

Apparently mongod is still running after the main process terminated. We shouldn't send a SIGKILL to a database - at least not after less than 1s. Why is `KillMode` needed? I think the old behavior with the noop SIGCONT `KillSignal` is preferable.
