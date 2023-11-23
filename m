From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enumerating release jobset names is single-threaded and slow
Date: Thu, 23 Nov 2023 02:46:22 +0000
Message-ID: <269357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269357
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only known way to enumerate the names of all packages/jobs in a release is the one used by ofborg for the eval-checks:

- https://github.com/nixos/ofborg#running-meta-checks-locally

This is obscenely slow and requires an absurd amount of memory.  It is entirely single-threaded with zero parallelism.  It peaks at 60gbytes of memory and takes 41 minutes on a 3ghz cpu.

This accounts for the vast majority of the cycle time for our CI.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269357
