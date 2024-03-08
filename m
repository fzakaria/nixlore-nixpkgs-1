From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `switch-to-configuration` starts unmodified units
Date: Fri, 08 Mar 2024 17:08:00 +0000
Message-ID: <294312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294312
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When a unit of `Type=simple` gets stopped, it will be activated again by `switch-to-configuration test` (or `... switch`) even if it didn't change.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Define a unit like
 ```nix
{ systemd.services.foo.script = '' /* ... */ ''; }
 ```
  It's not even relevant if it's supposed to be a short thing activated by a persistent timer or a long-running script, I observed the issue with both kinds of services already. (see below for more context on its dependencies).
2. `systemctl stop foo`
3. `switch-to-configuration test`
4. Now, `foo.service` should be started again.

### Expected behavior
`foo.service` shouldn't be started again.

### Screenshots
no

### Additional context
After `foo.service` is/was stopped, the issue can be boiled down to `systemctl daemon-reload; systemctl start multi-user.target` which is effectively issued by `switch-to-configuration.pl`.

Now, there are two combinations I've observed which may be relevant to the issue:

* `foo.service` had `wantedBy = [ "multi-user.target" ];` set. I _think_ if the service got stopped before (e.g. by hand), it shouldn't be brought up automagically by `switch-to-configuration.pl`.
* `foo.service` didn't have `wantedBy = [ "multi-user.target" ];` set and no other dependencies declared. However, it had a timer `foo.timer` declared like this:
  ```nix
  {
    wantedBy = [ "timers.target" ];
    after = [ "network-online.target" ];
    timerConfig = {
      Persistent = true;
      OnCalendar = "*-*-* 00/2:00:00";
      OnActiveSec = "0s";
    };
  }
  ```

### Notify maintainers
cc @dasj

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
GitHub: https://github.com/NixOS/nixpkgs/issues/294312
