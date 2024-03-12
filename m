From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Race condition between systemd-binfmt and systemd-tmpfiles when using `boot.binfmt`
Date: Tue, 12 Mar 2024 17:10:23 +0000
Message-ID: <295365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295365
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This bug was introduced in https://github.com/NixOS/nixpkgs/pull/263203

Before the folder `/run/binfmt` would be populated before  systemd even runs (in an activation script).
Now it seems `systemd-tmpfiles` and `systemd-binfmt` are running in parallel. Hence a race condition is occurring. 
Sometimes this works. Sometimes it doesn't.


### Steps To Reproduce
Reboot often and it will complain `/run/binfmt` doesn't exist every once and a while

```
Mar 12 17:58:59 utm systemd-binfmt[604]: /etc/binfmt.d/nixos.conf:1: Failed to add binary format 'rosetta': No such file or directory
Mar 12 17:58:59 utm systemd[1]: systemd-binfmt.service: Main process exited, code=exited, status=1/FAILURE
Mar 12 17:58:59 utm systemd[1]: systemd-binfmt.service: Failed with result 'exit-code'.
Mar 12 17:58:59 utm systemd[1]: Failed to start Set Up Additional Binary Formats.
```


### Expected behavior

`/run/binfmt` is created before `systemd-binfmt` is started

I expect that we can perhaps fix this with a:

```
systemd.services.systemd-binfmt.after = [ "systemd-tmpfiles-setup.service" ];
```

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@nikstur 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295365
