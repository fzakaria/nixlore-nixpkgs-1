From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/librenms: Add documentation and an option for syslog
Date: Mon, 02 Jun 2025 15:38:30 +0000
Message-ID: <410533.rc2121533229@nixpkgs.nixlore.dev>
In-Reply-To: <410533.rc2121099880@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev> <410533.rc2121099880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2121533229
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.md b/nixos/modules/services/monitoring/librenms.md
> @@ -0,0 +1,84 @@
> [...]
> +## Ignore certain mount points
> +
> +By default LibreNMS monitors every mount point including virtual devices.
> +This can be hard to get an overview over the actual state of the system.
> +
> +To counter this you can configure LibreNMS to ignore specified mount points.
> +LibreNMS upstream ignores these mount points by default: https://github.com/librenms/librenms/blob/d231d628c537747e73a5decb1f6ee585ceffc647/resources/definitions/config_definitions.json#L4372
> +However these defaults aren't set on NixOS by default so we need to add them manually to the settings attribute set.

I tried it but then the test VMs don't work anymore.
Didn't find a useful error however.

I to access the web interface but that shows a non-descriptive error.

```
librenms # [   40.468317] systemd[1]: Finished Preparation tasks for LibreNMS.
librenms # [   40.476264] systemd[1]: Starting LibreNMS API init...
librenms # [   40.479718] systemd[1]: Starting PHP FastCGI Process Manager service for pool librenms...
librenms # [   40.679727] php-fpm[1105]: [NOTICE] fpm is running, pid 1105
librenms # [   40.683520] php-fpm[1105]: [NOTICE] ready to handle connections
librenms # [   40.685740] systemd[1]: Started PHP FastCGI Process Manager service for pool librenms.
librenms # [   40.689064] php-fpm[1105]: [NOTICE] systemd monitor interval set to 10000ms
librenms # [   40.690096] systemd[1]: Reached target PHP FastCGI Process manager pools target.
librenms # [   41.337727] lnms-api-init-start[1108]: Warning! You will not be able to log in with this user because you are not using MySQL auth
librenms # [   41.916668] lnms-api-init-start[1108]: In LegacyAuth.php line 59:
librenms # [   41.918189] lnms-api-init-start[1108]:
librenms # [   41.919629] lnms-api-init-start[1108]:   Illegal offset type in isset or empty
librenms # [   41.921351] lnms-api-init-start[1108]:
librenms # [   42.348249] systemd[1]: lnms-api-init.service: Main process exited, code=exited, status=1/FAILURE
librenms # [   42.349506] systemd[1]: lnms-api-init.service: Failed with result 'exit-code'.
librenms # [   42.351157] systemd[1]: Failed to start LibreNMS API init.
librenms # [   42.351665] systemd[1]: lnms-api-init.service: Consumed 595ms CPU time, 50.8M memory peak, 6.5K incoming IP traffic, 34.6K outgoing IP traffic.
librenms # [   42.353653] systemd[1]: Reached target Multi-User System.
librenms # [   42.357833] systemd[1]: Starting syslog-ng daemon...
librenms # [   43.429354] systemd[1]: Started syslog-ng daemon.
librenms # [   43.431524] systemd[1]: Startup finished in 3.390s (kernel) + 40.039s (userspace) = 43.430s.
```

![image](https://github.com/user-attachments/assets/624a2516-9844-4de6-b6ec-3e340d1221bc)
