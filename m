From: "YaroKasear" <YaroKasear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcscd NOT authorized for action: access_pcsc
Date: Fri, 23 Feb 2024 16:39:56 +0000
Message-ID: <290926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290926
X-GitHub-Login: YaroKasear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since updating nixpkgs-unstable this morning my Yubikey stopped working again with gpg. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to use anything using a smartcard with gpg (In my case a Yubikey.)

### Expected behavior
Being asked for my PIN and unlocking things using pcscd gpg-agent stuff. 

### Additional context

It keeps asking me to insert my Yubikey despite being present. 

Running `gpg --card-status` returns the following:

```
gpg: selecting card failed: Service is not running
gpg: OpenPGP card not available: Service is not running
```

Checking the status for pcscd gives me:

```
○ pcscd.service - PC/SC Smart Card Daemon
     Loaded: loaded (/etc/systemd/system/pcscd.service; linked; preset: enabled)
    Drop-In: /nix/store/6npwg6586svdyf1p4fdz8as91859kp34-system-units/pcscd.service.d
             └─overrides.conf
     Active: inactive (dead) since Fri 2024-02-23 10:31:13 CST; 27s ago
   Duration: 1min 16.442s
TriggeredBy: ● pcscd.socket
       Docs: man:pcscd(8)
    Process: 6102 ExecStart=/nix/store/pkw8q8vf74c2mlj3ir51aafqjmz5q7ia-pcsclite-with-polkit-2.0.1/bin/pcscd -f -x -c /nix/store/38wcpbh4yss3vh35vrazm1wbns0vld61-reader.conf (code=exited, status=0/SUCCESS)
   Main PID: 6102 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
        CPU: 71ms

Feb 23 10:29:57 loki systemd[1]: Started PC/SC Smart Card Daemon.
Feb 23 10:29:57 loki pcscd[6102]: 00000000 auth.c:143:IsClientAuthorized() Process 4574 (user: 1000) is NOT authorized for action: access_pcsc
Feb 23 10:29:57 loki pcscd[6102]: 00000081 winscard_svc.c:355:ContextThread() Rejected unauthorized PC/SC client
Feb 23 10:30:09 loki pcscd[6102]: 12486287 ccid_usb.c:1663:InterruptStop() libusb_cancel_transfer failed: LIBUSB_ERROR_NO_DEVICE
Feb 23 10:30:12 loki pcscd[6102]: 02394614 auth.c:143:IsClientAuthorized() Process 4574 (user: 1000) is NOT authorized for action: access_pcsc
Feb 23 10:30:12 loki pcscd[6102]: 00000057 winscard_svc.c:355:ContextThread() Rejected unauthorized PC/SC client
Feb 23 10:31:13 loki systemd[1]: pcscd.service: Deactivated successfully.
```

Most telling here is the "NOT authorized for action" part. This looks like an issue that might have been resolved in nixpkgs previously. 

[https://github.com/NixOS/nixpkgs/issues/280826](url)

I didn't see anything about PolicyKit, though, so not sure this is the same issue. 

### Notify maintainers

@anthonyroussel 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.17, NixOS, 24.05 (Uakari), 24.05.20240222.98b00b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290926
