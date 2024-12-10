From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Service borgbackup.jobs fails if username of user define in users.users is not equal to users.users attribute set
Date: Tue, 10 Dec 2024 05:20:08 +0000
Message-ID: <363826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363826
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
If you define a username with `users.users.<name>.name` which is different from the attribute set name (`<name>`), then that user cannot be used in `borgbackup.jobs.user`.

## Steps To Reproduce

Create a configuration that has this:
```
users.users.Alice = {
  name = "Bob";
  isNormalUser = true;
};
services.borgbackup.jobs.backupJob = {
  ...
  user = "Bob";
  ...
};
```
Building the derivation fails with "error: attribute 'Bob' missing". This is because the borgbackup module definition has `userHome = config.users.users.${cfg.user}.home;`, where `${cfg.users}` evaluates to `"Bob"`, but obviously `config.users.users.Bob` does not exist.

If we use `services.borgbackup.jobs.backupJob.user = "Alice";` instead, then the derivation creates a systemd service that is run by user "Alice", which is also wrong.

## Expected behavior

The above configuration example should work.

## Notify maintainers

@dotlambda
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363826
