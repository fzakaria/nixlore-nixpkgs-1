From: "ailocam" <ailocam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: postgresql [multiple versions] - broken package
Date: Mon, 06 Jan 2025 05:28:05 +0000
Message-ID: <371348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371348
X-GitHub-Login: ailocam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Package Information

In response to CVE-2024-10978 the PostgreSQL maintainers released a security patch and back-ported it to all supported versions: 17.1, 16.5, 15.9, 14.14, 13.17. 12.21

But these new versions introduced a serious bug, as noted in this [news post](https://www.postgresql.org/about/news/postgresql-172-166-1510-1415-1318-and-1222-released-2965/):
```The fix for CVE-2024-10978 accidentally caused settings for role to not be applied if they come from non-interactive sources, including previous ALTER {ROLE|DATABASE} commands and the PGOPTIONS environment variable.```

This silently breaks the `ALTER {ROLE|DATABASE} SET role` statement. This can result in database objects being created with incorrect ownership which has security implications and can result in application downtime.

The versions listed above should be considered "broken".

Further details:
https://www.postgresql.org/message-id/CADOZwSb0UsEr4_UTFXC5k7=fyyK8uKXekucd+-uuGjJsGBfxgw@mail.gmail.com

- Package name: postgresql
- Latest released version:  17.2
- Current version on the unstable channel: 17.2
- Current version on the stable/release channel: 16.5

## Checklist

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

## Notify maintainers

@wolfgangwalther 
@ivan 
@Ma27 
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371348
