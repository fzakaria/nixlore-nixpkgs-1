From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Wed, 19 Feb 2025 17:20:34 +0000
Message-ID: <367433.rc1962085004@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1895052681@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1895052681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1962085004
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -78,60 +78,73 @@ in
> [...]
> +        serviceConfig = {
> +          Type = "oneshot";
> +          User = "nextcloud";
> +          Group = "nextcloud";
> +          ExecStart = "${lib.getExe cfgN.occ} notify_push:setup ${cfg.nextcloudUrl}/push";
> +          LoadCredential = config.systemd.services.nextcloud-cron.serviceConfig.LoadCredential;
> +        };
>        };

No it doesn't.

It ignores the failure on a restart, i.e. if a unit gets _restarted_ because of a failure, the failure state is skipped (thus units with a `Require` dependency don't break). However, if the unit fails without getting restarted (e.g. after too many restart), the unit is marked as failed.

To give an example:

```nix
{
  systemd.services = {
    setup = {
      wantedBy = [ "multi-user.target" ];
      script = ''
        exit 1
      '';
      serviceConfig = {
        Restart = "on-failure";
        RestartMode = "direct";
        Type = "oneshot";
      };
    };
    notify = {
      wantedBy = [ "multi-user.target" ];
      requires = [ "setup.service" ];
      after = [ "setup.service" ];
      path = with pkgs; [ coreutils ];
      script = ''
        while true; do
          sleep 1
          echo lalala
        done
      '';
    };
  };
}
```

On activation, the `systemd` log looks like this:

```
Feb 19 18:15:32 snens systemd[1]: Starting setup.service...
Feb 19 18:15:32 snens systemd[1]: setup.service: Main process exited, code=exited, status=1/FAILURE
Feb 19 18:15:32 snens systemd[1]: setup.service: Failed with result 'exit-code'.
Feb 19 18:15:32 snens systemd[1]: setup.service: Scheduled restart job, restart counter is at 1.
Feb 19 18:15:32 snens systemd[1]: Starting setup.service...
Feb 19 18:15:32 snens systemd[1]: setup.service: Main process exited, code=exited, status=1/FAILURE
Feb 19 18:15:32 snens systemd[1]: setup.service: Failed with result 'exit-code'.
Feb 19 18:15:33 snens systemd[1]: setup.service: Scheduled restart job, restart counter is at 2.
Feb 19 18:15:33 snens systemd[1]: Starting setup.service...
Feb 19 18:15:33 snens systemd[1]: setup.service: Main process exited, code=exited, status=1/FAILURE
Feb 19 18:15:33 snens systemd[1]: setup.service: Failed with result 'exit-code'.
Feb 19 18:15:33 snens systemd[1]: setup.service: Scheduled restart job, restart counter is at 3.
Feb 19 18:15:33 snens systemd[1]: Starting setup.service...
Feb 19 18:15:33 snens systemd[1]: setup.service: Main process exited, code=exited, status=1/FAILURE
Feb 19 18:15:33 snens systemd[1]: setup.service: Failed with result 'exit-code'.
Feb 19 18:15:33 snens systemd[1]: setup.service: Scheduled restart job, restart counter is at 4.
Feb 19 18:15:33 snens systemd[1]: Starting setup.service...
Feb 19 18:15:33 snens systemd[1]: setup.service: Main process exited, code=exited, status=1/FAILURE
Feb 19 18:15:33 snens systemd[1]: setup.service: Failed with result 'exit-code'.
Feb 19 18:15:33 snens systemd[1]: setup.service: Scheduled restart job, restart counter is at 5.
Feb 19 18:15:33 snens systemd[1]: setup.service: Start request repeated too quickly.
Feb 19 18:15:33 snens systemd[1]: setup.service: Failed with result 'exit-code'.
Feb 19 18:15:33 snens systemd[1]: Failed to start setup.service.
Feb 19 18:15:33 snens systemd[1]: Dependency failed for notify.service.
Feb 19 18:15:33 snens systemd[1]: notify.service: Job notify.service/start failed with result 'dependency'.
```

As you can see, `notify.service` will fail _after_ `setup.service` failed to start 5 times (due to too many restarts).
And yes, `setup.service` is marked as failed.

Now, with the `RestartMode=direct` commented out, `notify.service` will fail (with result 'dependency') after the first failure of `setup.service`. So yes, `RestartMode=direct` is what we want.
