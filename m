From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ddclient: race condition (in systemd?)
Date: Tue, 22 Oct 2024 05:33:49 +0000
Message-ID: <350408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350408
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There appears to be a race in the ddclient.service startup code, causing it to fail _sometimes_ (very seldomly):
```
Oct 22 04:56:06 systemd[1]: Starting Dynamic DNS Client...
Oct 22 04:56:07 systemd[1]: ddclient.service: Deactivated successfully.
Oct 22 04:56:07 systemd[1]: Finished Dynamic DNS Client.
Oct 22 04:56:07 systemd[1]: ddclient.service: Consumed 687ms CPU time, received 4.1K IP traffic, sent 1.4K IP traffic.
Oct 22 05:06:09 systemd[1]: Starting Dynamic DNS Client...
Oct 22 05:06:09 llnp7r077wh33yhff5l88yi5p15b1nrf-ddclient-prestart[272874]: install: invalid user 'ddclient'
Oct 22 05:06:09 llnp7r077wh33yhff5l88yi5p15b1nrf-ddclient-prestart[272876]: Traceback (most recent call last):
Oct 22 05:06:09 llnp7r077wh33yhff5l88yi5p15b1nrf-ddclient-prestart[272876]:   File "/nix/store/2pbr37ml3m26k063m4qdap4mkr2nig24-replace-secret/bin/replace-secret", line 22, in <module>
Oct 22 05:06:09 llnp7r077wh33yhff5l88yi5p15b1nrf-ddclient-prestart[272876]:     with open(args.secret_file) as sf, open(args.file, 'r+') as f:
Oct 22 05:06:09 llnp7r077wh33yhff5l88yi5p15b1nrf-ddclient-prestart[272876]:                                        ^^^^^^^^^^^^^^^^^^^^^
Oct 22 05:06:09 llnp7r077wh33yhff5l88yi5p15b1nrf-ddclient-prestart[272876]: FileNotFoundError: [Errno 2] No such file or directory: '/run/ddclient/ddclient.conf'
Oct 22 05:06:09 systemd[1]: ddclient.service: Control process exited, code=exited, status=1/FAILURE
Oct 22 05:06:09 systemd[1]: ddclient.service: Failed with result 'exit-code'.
Oct 22 05:06:09 systemd[1]: Failed to start Dynamic DNS Client.
Oct 22 05:16:21 systemd[1]: Starting Dynamic DNS Client...
Oct 22 05:16:23 ddclient[273752]: SUCCESS:  updating *: good: IP address set to REDACTED
Oct 22 05:16:24 ddclient[273752]: SUCCESS:  updating @: good: IP address set to REDACTED
Oct 22 05:16:24 systemd[1]: ddclient.service: Deactivated successfully.
```
### Steps To Reproduce
1. Enable `services.ddclient = { enable = true; other settings; }`
2. Run it for days/weeks/months.
3. Watch the above error happen.

### Expected behavior
It always works.

### Notify maintainers

### Metadata
NixOS 24.05.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350408
