From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add NixOS options: fileSystems.<name>.enable and boot.specialFileSystems.<name>.enable
Date: Thu, 18 Apr 2024 18:50:11 +0000
Message-ID: <305121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305121
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need this, and I really can't find a nice workaround without maintaining a local fork of `nixpkgs` so here we are :)

**What this does**

this adds:

`fileSystems.<name>.enable`
and
`boot.specialFileSystems.<name>.enable`

both are enabled by default, so everything works as before.

(I only need the second one, but they share the same submodule, so both are modified)

**Why I need this**

I want to create some nspawn containers with NixOS on the guest (but without sharing /nix so that the guest is fully autonomous).

The issue is that the guest NixOS will try and fail to mount `/dev`, `/dev/pts`, `/dev/shm` and `/run`, which is ok because they are already mounted by the host when preparing the container.

So I want to disable them in `boot.specialFilesystems` but that currently impossible without overriding everything, including useful entries like `/run/key` and `/run/wrappers`.

I need something like `environment.etc.<name>.enable` to disable them without removing everything.

**About this PR**

I created this PR as a draft to get feedback on the idea. The current code is mainly for illustration.

I don't really know who to mention, so here are the 2 last committers to this file: @dasJ @ElvishJerricco, please add anyone who might be interested.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/305121
base-commit: 55100e887d452ae9a8d4cca5ea32ab152ddc6229
