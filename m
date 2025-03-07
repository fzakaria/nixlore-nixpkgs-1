From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Include all NixOS systemd tests in the package's test output
Date: Fri, 07 Mar 2025 16:56:58 +0000
Message-ID: <375480.c2706951387@nixpkgs.nixlore.dev>
In-Reply-To: <375480@nixpkgs.nixlore.dev>
References: <375480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375480#issuecomment-2706951387
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following relevant `nixosTests` fail to **evaluate** for me:

- [ ] `nixosTests.systemd-initrd-bridge`. The networking.interfaces."eth1" must not have any defined ips when it is a slave.

The following relevant `nixosTests` tests fail for me:

- [ ] `nixosTests.systemd-initrd-vconsole`. Fails because it is looking for the machine to spit back `arstneio` but instead it responds with `rstneio` (no `a`). Hangs until it times out.
- [ ] `nixosTests.systemd-journal-gateway`. Fails because `Option --trust= is not available.` in `systemd-journal-gatewayd`.
- [ ] `nixosTests.systemd-journal`. Fails because the test "auditd enabled" errors: "command `grep 'unit=systemd-journald' /var/log/audit/audit.log` failed (exit code 1)"
- [ ] `nixosTests.installer-systemd-stage-1.clevisZfsParentDatasetFallback`. Hangs waiting for a password prompt.
- [ ] `nixosTests.installer-systemd-stage-1.bcachefsSimple` and `nixosTests.installer-systemd-stage-1.bcachefsEncrypted`. Fails to boot. I suspect this is a real issue, but I haven't dug in further.

All the rest of the tests pass.
