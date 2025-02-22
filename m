From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 03:40:15 +0000
Message-ID: <383282.rc1966420290@nixpkgs.nixlore.dev>
In-Reply-To: <383282.rc1966414560@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.rc1966414560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966420290
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -258,6 +384,67 @@ in
> [...]
> +        after = tlsServices;
> +        unitConfig = {
> +          ConditionPathExists = lib.optionals (tlsServices != [ ]) (
> +            map (certName: "${certs.${certName}.directory}/fullchain.pem") certNames.all
> +          );
> +          # Disable rate limiting for this, since it may be triggered quickly
> +          # a bunch of times if a lot of certificates are renewed in quick
> +          # succession. Unlike NGINX, it seems a restart is needed over a

The first part about rate limiting is straight from the Nginx docs.

```
caclienth2o # [   13.180436] systemd[1]: Reloading H2O HTTP server...
caclienth2o # [   13.250612] (kill)[1090]: h2o.service: Referenced but unset environment variable evaluates to an empty string: MAINPID
caclienth2o # [   13.257661] kill[1090]: kill: no process ID specified
caclienth2o # [   13.258184] kill[1090]: Try '/nix/store/fr9yr63a1267cr0r86w18c77mh3xavcc-coreutils-9.6/bin/kill --help' for more information.
caclienth2o # [   13.260348] systemd[1]: h2o.service: Control process exited, code=exited, status=1/FAILURE
caclienth2o # [   13.262185] h2o-start[910]: received TERM, sending TERM to all workers:911
caclienth2o # [   13.262965] h2o-start[911]: received SIGTERM, gracefully shutting down
(finished: waiting for unit acme-finished-caclienth2o.target, in 7.60 seconds)
caclienth2o: waiting for unit h2o.service
caclienth2o # [   18.025288] h2o-start[910]: worker 911 died, status:0
caclienth2o # [   18.025864] h2o-start[910]: exiting
caclienth2o # [   18.031798] systemd[1]: h2o.service: Failed with result 'exit-code'.
caclienth2o # [   18.033576] systemd[1]: Reload failed for H2O HTTP server.
caclienth2o # [   18.034555] systemd[1]: h2o.service: Consumed 281ms CPU time, 35.3M memory peak, 591B incoming IP traffic, 768B outgoing IP traffic.
caclienth2o # [   18.039569] systemctl[1084]: Job for h2o.service failed because the control process exited with error code.
caclienth2o # [   18.040675] systemctl[1084]: See "systemctl status h2o.service" and "journalctl -xeu h2o.service" for details.
caclienth2o # [   18.043906] systemd[1]: h2o-config-reload.service: Main process exited, code=exited, status=1/FAILURE
caclienth2o # [   18.044839] systemd[1]: h2o-config-reload.service: Failed with result 'exit-code'.
caclienth2o # [   18.046122] systemd[1]: Failed to start h2o-config-reload.service.
```

There a possibility reload could be fixed if I knew how to fix this PID error. After the crash H2O was restarted which then worked, so I had just changed reload to restart.
