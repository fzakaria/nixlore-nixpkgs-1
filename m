From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.rtslib: 2.2.0 -> 2.2.2
Date: Sat, 15 Mar 2025 13:46:15 +0000
Message-ID: <389871.c2726569112@nixpkgs.nixlore.dev>
In-Reply-To: <389871@nixpkgs.nixlore.dev>
References: <389871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389871#issuecomment-2726569112
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `iscsi-root` passed locally, but `iscsi-multipath-root` failed.

`iscsi-multipath-root` is already failing as darwin (as `rtslib/bin/targetctl` does not exist).
Now it fails with:
```
initiatorAuto # [   11.790184] iscsiadm[1002]: iscsiadm: cannot make connection to 2001:db8:1::3: Connection refused
(finished: waiting for unit iscsid.service, in 12.72 seconds)
initiatorAuto: waiting for unit iscsi.service
initiatorAuto # [   12.791980] iscsiadm[1002]: iscsiadm: cannot make connection to 2001:db8:1::3: Connection refused
initiatorAuto # [   13.792591] iscsiadm[1002]: iscsiadm: cannot make connection to 2001:db8:1::3: Connection refused
initiatorAuto # [   14.793392] iscsiadm[1002]: iscsiadm: cannot make connection to 2001:db8:1::3: Connection refused
initiatorAuto # [   15.793970] iscsiadm[1002]: iscsiadm: cannot make connection to 2001:db8:1::3: Connection refused
initiatorAuto # [   16.795276] iscsiadm[1002]: iscsiadm: cannot make connection to 2001:db8:1::3: Connection refused
initiatorAuto # [   16.796399] iscsiadm[1002]: iscsiadm: connection login retries (reopen_max) 5 exceeded
initiatorAuto # [   16.797912] iscsiadm[1002]: iscsiadm: Could not perform SendTargets discovery: iSCSI PDU timed out
initiatorAuto # [   16.799454] systemd[1]: iscsi.service: Control process exited, code=exited, status=11/n/a
initiatorAuto # [   16.800606] systemd[1]: iscsi.service: Failed with result 'exit-code'.
initiatorAuto # [   16.802064] systemd[1]: Failed to start Login and scanning of iSCSI devices.
initiatorAuto # [   16.803209] systemd[1]: iscsi.service: Consumed 8ms CPU time, 1.6M memory peak, 360B incoming IP traffic, 480B outgoing IP traffic.
initiatorAuto # [   16.805299] systemd[1]: Reached target Remote File Systems.
initiatorAuto # [   16.807615] systemd[1]: Starting Permit User Sessions...
initiatorAuto # [   16.827594] systemd[1]: Finished Permit User Sessions.
initiatorAuto # [   16.830333] systemd[1]: Started Getty on tty1.
initiatorAuto # [   16.831572] systemd[1]: Reached target Login Prompts.
initiatorAuto # [   16.832590] systemd[1]: Reached target Multi-User System.
initiatorAuto # [   16.833583] systemd[1]: Startup finished in 2.969s (kernel) + 13.861s (userspace) = 16.831s.
```

Technically it's not a regression, but it's not ideal.
I am not familiar at all with this software, so I'm not sure about what we should do.
