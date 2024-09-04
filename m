From: "Neuro-NX" <Neuro-NX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: NULLFS Virtual Filesystem
Date: Wed, 04 Sep 2024 20:36:04 +0000
Message-ID: <339620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339620
X-GitHub-Login: Neuro-NX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
A virtual file system that behaves like `/dev/null`.

I use it to discard unwanted files writing to my SSDs, that do not need to be read, such as caches and temp files. You can also set a mount option `write=FILE` to prevent a file being discarded which is placed in RAM.

Refer to [Use Cases](https://github.com/abbbi/nullfsvfs?tab=readme-ov-file#usecases).

It can handle regular file operations like mkdir/rmdir/ln but writing to files does **NOT** store any data. The file size is however saved, reading from the files behaves like reading from `/dev/zero`.

Writing and reading is basically an NOOP, so it can be used for performance testing with applications that require directory structures.

Implemented as kernel module, instead of
using FUSE, there is absolutely no overhead for copying application data from user to kernel space while performing write or read operations.

**Metadata**

* homepage URL: https://github.com/abbbi/nullfsvfs
* source URL: https://github.com/abbbi/nullfsvfs
* license: GPL-3.0
* platforms: unix, linux, darwin (not sure)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339620
