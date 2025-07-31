From: "sofiedotcafe" <sofiedotcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session hangs when logging in too fast after boot
Date: Thu, 31 Jul 2025 16:47:10 +0000
Message-ID: <312772.c3140658784@nixpkgs.nixlore.dev>
In-Reply-To: <312772@nixpkgs.nixlore.dev>
References: <312772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312772#issuecomment-3140658784
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw @JohnRTitor asked for `journalctl` logs before? I may have found something:
```
Jul 31 19:24:01 azalea systemd[1]: Starting Display Manager...
Jul 31 19:24:01 azalea systemd[1]: Started Display Manager.
Jul 31 19:24:07 azalea gdm-password][2136]: gkr-pam: unable to locate daemon control file
Jul 31 19:24:07 azalea gdm-password][2136]: gkr-pam: stashed password to try later in open session
Jul 31 19:24:07 azalea gdm-password][2136]: pam_unix(gdm-password:session): session opened for user sofie(uid=1001) by (uid=0)
Jul 31 19:24:08 azalea gdm-password][2136]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
Jul 31 19:24:09 azalea gdm[1343]: Gdm: GdmDisplay: Session never registered, failing
Jul 31 19:24:11 azalea gdm-password][3002]: gkr-pam: unable to locate daemon control file
Jul 31 19:24:11 azalea gdm-password][3002]: gkr-pam: stashed password to try later in open session
Jul 31 19:24:11 azalea gdm-password][3002]: pam_unix(gdm-password:session): session opened for user sofie(uid=1001) by (uid=0)
Jul 31 19:24:11 azalea gdm-password][3002]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
Jul 31 19:24:13 azalea gdm[1343]: Gdm: Child process -1477 was already dead.
```
