From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/test-driver: clear the notify state when a container starts again
Date: Sat, 12 Dec 2026 14:25:51 +0000
Message-ID: <601372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601372
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After `shutdown()` and `start()`, `NspawnMachine` kept the ready flag, the leader PID and the cached `get_systemd_process` of the old container. Commands then went to the PID of the stopped container and failed with `nsenter: cannot open /proc/<pid>/ns/cgroup`. `start()` now clears this state.

Found while reviewing #591013 (see https://github.com/NixOS/nixpkgs/pull/591013#discussion_r4898599342).

## Things done

- [x] Added `nixosTests.nixos-test-driver.nspawn-restart`. It fails without the fix (`nsenter` error above) and passes with it.

Assisted-by: Claude:claude-fable-5-2

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601372
base-commit: ec07ef99632119a20b488c48649dd3b04bb6a3b9
