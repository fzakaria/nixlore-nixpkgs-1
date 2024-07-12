From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: guix: daemon too old, causes issues with time-machine
Date: Fri, 12 Jul 2024 07:48:28 +0000
Message-ID: <326500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326500
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Linked from: https://issues.guix.gnu.org/72061

> While running:
>  guix pull -q --commit=0ff72d105
> on two different machines, we found that the resulting derivation would
be different (...)

> This would suggest something’s happening in a non-deterministic or
stateful fashion.

Digging into the issue, the problem could be that the daemon we have in nixpkgs (1.4.0) is too old.

### Steps To Reproduce

```
guix time-machine -q  --commit=0ff72d105 -- build avahi -d
```

Resulting derivation should be:

```
/gnu/store/fy39r2y8dg2ycdzvnbqyfd1kpandnpxb-avahi-0.8.drv
```

While my result is:
```
/gnu/store/vhj8f01bwddshnc75ar5z62ndcij4pgy-avahi-0.8.drv
```


### Notify maintainers
@foo-dogsquared  @cafkafk 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326500
