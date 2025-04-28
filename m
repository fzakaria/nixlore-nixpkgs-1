From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 2.9.5 -> 2.10.2
Date: Mon, 28 Apr 2025 07:03:39 +0000
Message-ID: <391513.c2834178098@nixpkgs.nixlore.dev>
In-Reply-To: <391513@nixpkgs.nixlore.dev>
References: <391513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391513#issuecomment-2834178098
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg reports a VM test failure

```
machine # [   23.456719] sssd_pam[1042]: Starting with debug level = 0x0070
machine # [   23.460668] sssd_pam[1042]: Starting up
machine # [   23.468213] sssd_pam[1042]: WARNING: Module [memberof] not found - do you need to set LDB_MODULES_PATH?
machine # [   23.472381] sssd_pam[1042]: Unable to load modules for /var/lib/sss/db/cache_example.org.ldb: (null)
machine # [   23.476518] sssd_pam[1042]: sysdb_ldb_connect failed.
machine # [   23.480194] sssd_pam[1042]: Could not open the sysdb cache [5]: Input/output error
machine # [   23.484301] sssd_pam[1042]: Cannot connect to database for example.org: [5]: Input/output error
machine # [   23.488616] sssd_pam[1042]: fatal error initializing sysdb connection
machine # [   23.492169] sssd_pam[1042]: sss_process_init() failed
machine # [   23.503494] sssd[984]: Child [1042] ('pam':'pam') exited with code [3]
machine # [   23.507370] sssd[984]: Process [pam], definitely stopped!
machine # [   23.510550] sssd[984]: Exiting the SSSD. Could not restart critical service [pam].
machine # [   23.514305] sssd[984]: Returned with: 1
machine # [   23.516740] sssd[984]: Terminating [sudo][1001]
machine # [   23.519830] sssd_sudo[1001]: SIGTERM: killing children
machine # [   23.522451] sssd_sudo[1001]: Shutting down (status = 0)
machine # [   23.525350] sssd_sudo[1001]: Shutting down (status = 0)
machine # [   23.531999] sssd[984]: Child [sudo] exited gracefully
machine # [   23.534165] sssd[984]: Terminating [nss][999]
machine # [   23.539133] sssd_nss[999]: SIGTERM: killing children
machine # [   23.542161] sssd_nss[999]: Shutting down (status = 0)
machine # [   23.544256] sssd_nss[999]: Shutting down (status = 0)
machine # [   23.555931] sssd[984]: Child [nss] exited gracefully
machine # [   23.557917] sssd[984]: Terminating [example.org][991]
machine # [   23.564787] sssd_be[991]: SIGTERM: killing children
machine # [   23.567776] slapd[1007]: conn=1001 op=3 UNBIND
machine # [   23.569527] sssd_be[991]: Shutting down (status = 0)
machine # [   23.572507] slapd[1007]: conn=1001 fd=14 closed
machine # [   23.574212] sssd_be[991]: Shutting down (status = 0)
machine # [   23.590933] sssd[984]: Child [example.org] terminated with a signal
machine # [   23.594152] sssd[984]: Error removing pidfile! (2 [No such file or directory])
machine # [   23.608614] systemd[1]: sssd.service: Control process exited, code=exited, status=1/FAILURE
machine # [   23.612113] systemd[1]: sssd.service: Failed with result 'exit-code'.
```
