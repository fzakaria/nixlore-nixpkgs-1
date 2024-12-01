From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wakapi: setting passwordSaltFile does not work when smtpPasswordFile is unset
Date: Sun, 01 Dec 2024 11:51:42 +0000
Message-ID: <360749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360749
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

systemd service for wakapi uses following construct:
```
EnvironmentFile = [
          (optional (cfg.passwordSaltFile != null) cfg.passwordSaltFile)
          (optional (cfg.smtpPasswordFile != null) cfg.smtpPasswordFile)
];
```
At: https://github.com/NixOS/nixpkgs/blob/a466f1462734692cd484f184a978187f250eabdc/nixos/modules/services/web-apps/wakapi.nix#L146-L147

When `passwordSaltFile` is set but `smtpPasswordFile` is unset this results in following in systemd unit:
```
EnvironmentFile=<path to salt file>
EnvironmentFile=
```
As per systemd docs - this results in "wiping" EnvironmentFile config.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Set passwordSaltFile and unset smtpPasswordFile
2. Try to login with valid password
3. Failure...

## Expected behavior

It should be possible to set `passwordSaltFile` without setting `smtpPasswordFile`

## Additional context

Perhaps just using `mkIf` instead of `optional` might serve?

As a workaround setting `smtpPasswordFile` to same value as `passwordSaltFile` makes things work.

## Metadata

## Notify maintainers
@isabelroses @NotAShelf

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360749
