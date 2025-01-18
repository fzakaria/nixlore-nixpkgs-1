From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: domainname.service failing to start at boot
Date: Sat, 18 Jan 2025 13:48:02 +0000
Message-ID: <374770.c2599724215@nixpkgs.nixlore.dev>
In-Reply-To: <374770@nixpkgs.nixlore.dev>
References: <374770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374770#issuecomment-2599724215
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you get more logs with `journalctl -xeu domainname.service`?

For sure, but it doesn't look very illuminating:

```
Jan 18 10:23:47 sus systemd[1]: Starting domainname.service...
░░ Subject: A start job for unit domainname.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit domainname.service has begun execution.
░░ 
░░ The job identifier is 158.
Jan 18 10:23:47 sus systemd[1]: domainname.service: Deactivated successfully.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit domainname.service has successfully entered the 'dead' state.
Jan 18 10:23:47 sus systemd[1]: Finished domainname.service.
░░ Subject: A start job for unit domainname.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit domainname.service has finished successfully.
░░ 
░░ The job identifier is 158.
Jan 18 10:23:47 sus systemd[1]: Starting domainname.service...
░░ Subject: A start job for unit domainname.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit domainname.service has begun execution.
░░ 
░░ The job identifier is 342.
Jan 18 10:23:47 sus systemd[1]: domainname.service: Deactivated successfully.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit domainname.service has successfully entered the 'dead' state.
Jan 18 10:23:47 sus systemd[1]: Finished domainname.service.
░░ Subject: A start job for unit domainname.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit domainname.service has finished successfully.
░░ 
░░ The job identifier is 342.
Jan 18 10:23:47 sus systemd[1]: Starting domainname.service...
░░ Subject: A start job for unit domainname.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit domainname.service has begun execution.
░░ 
░░ The job identifier is 1133.
Jan 18 10:23:47 sus systemd[1]: domainname.service: Deactivated successfully.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit domainname.service has successfully entered the 'dead' state.
Jan 18 10:23:47 sus systemd[1]: Finished domainname.service.
░░ Subject: A start job for unit domainname.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit domainname.service has finished successfully.
░░ 
░░ The job identifier is 1133.
Jan 18 10:23:47 sus systemd[1]: Starting domainname.service...
░░ Subject: A start job for unit domainname.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit domainname.service has begun execution.
░░ 
░░ The job identifier is 1232.
Jan 18 10:23:48 sus systemd[1]: domainname.service: Deactivated successfully.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit domainname.service has successfully entered the 'dead' state.
Jan 18 10:23:48 sus systemd[1]: Finished domainname.service.
░░ Subject: A start job for unit domainname.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit domainname.service has finished successfully.
░░ 
░░ The job identifier is 1232.
Jan 18 10:23:48 sus systemd[1]: domainname.service: Start request repeated too quickly.
Jan 18 10:23:48 sus systemd[1]: domainname.service: Failed with result 'start-limit-hit'.
░░ Subject: Unit failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit domainname.service has entered the 'failed' state with result 'start-limit-hit'.
Jan 18 10:23:48 sus systemd[1]: Failed to start domainname.service.
░░ Subject: A start job for unit domainname.service has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit domainname.service has finished with a failure.
░░ 
░░ The job identifier is 1319 and the job result is failed.
Jan 18 10:23:48 sus systemd[1]: domainname.service: Start request repeated too quickly.
Jan 18 10:23:48 sus systemd[1]: domainname.service: Failed with result 'start-limit-hit'.
░░ Subject: Unit failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit domainname.service has entered the 'failed' state with result 'start-limit-hit'.
Jan 18 10:23:48 sus systemd[1]: Failed to start domainname.service.
░░ Subject: A start job for unit domainname.service has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit domainname.service has finished with a failure.
░░ 
░░ The job identifier is 1420 and the job result is failed.
```
