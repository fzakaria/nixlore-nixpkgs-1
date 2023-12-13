From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd functions changed or broken running networkd and NixOS 23.11
Date: Wed, 13 Dec 2023 11:20:18 +0000
Message-ID: <272426.c1853732084@nixpkgs.nixlore.dev>
In-Reply-To: <272426@nixpkgs.nixlore.dev>
References: <272426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272426#issuecomment-1853732084
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to package up the reproducer (ish) here:

https://github.com/srhb/repro-resolved-host/tree/main

Assuming I patched systemd correctly in `useNetworkd-fixed`, https://github.com/systemd/systemd/pull/28370 isn't the entire culprit -- it still fails with the PR reverted. Maybe I'll try bisecting systemd instead. Does anyone know whether it should be enough to replace `systemd.package` instead? Rebuilding the entire dependency tree is no fun at all.
