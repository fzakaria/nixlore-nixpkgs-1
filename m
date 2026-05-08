From: "llyama" <llyama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation/feature: How to configure GNOME Remote Desktop
Date: Fri, 08 May 2026 15:07:52 +0000
Message-ID: <266774.c4407485829@nixpkgs.nixlore.dev>
In-Reply-To: <266774@nixpkgs.nixlore.dev>
References: <266774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266774#issuecomment-4407485829
X-GitHub-Login: llyama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.

> > `grdctl rdp set-credentials ${cfg.headless.username} $RDP_PASS`
>
> I fear this might/could cause the password to:
>
>  * end up being visible in the process table
> * and up being logged in the service's journal
>
> I can't think of a proper fix to this issue right now - I'm not sure whether [`ProtectProc=`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#ProtectProc=) might be helpful here?

I believe it does leak into the process table for the short time it's running. It doesn't end up in the system's journal though. This [bug report](https://gitlab.gnome.org/GNOME/gnome-remote-desktop/-/work_items/306) does mention it, but it seems to leak due to the `pkexec` done by `grdctl` when invoked with `--system`. As this setup service runs under `gnome-remote-desktop` and doesn't use `--system` it doesn't do the `pkexec` and leak into the journal.

~~I tried piping the credentials to stdin through various methods, but it segfaults every time. `printf "%s\n%s\n" my_username my_password | grdctl rdp set-credentials` causes a segfault. Maybe this is something upstream could look at?~~

It seems you can use stdin just for the password and that works successfully. `grdctl rdp set-credentials my_username <<< "$RDP_PASS"` works! This seems good enough?

Another approach could be to write directly to `credentials.ini`. Which stores the user/password in plaintext under `/var/lib/gnome-remote-desktop`, but you'd have to use the same escape sequence rules on the inputs as the real file uses. I didn't really want to rely on implementation details of the service more than I am already.

I think `ProtectProc=` is about protecting _this_ service from seeing _other_ services, which isn't what we want.

> > The password file should be readable by gnome-remote-desktop.
>
> You could use [systemd-credentials](https://systemd.io/CREDENTIALS/) to pass `passwordFile` to the unit, then systemd will make the secret accessible within the unit under a fixed path (`$CREDENTIALS_DIRECTORY/your-secret-name`) and the file in your filesystem can be equipped with minimal permissions.

That's a good idea. I've implemented it and it works when the password file is only readable by root.
