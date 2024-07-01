From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scion: use RuntimeDirectory instead of StateDirectory
Date: Mon, 01 Jul 2024 13:09:22 +0000
Message-ID: <323200.c2200101505@nixpkgs.nixlore.dev>
In-Reply-To: <323200@nixpkgs.nixlore.dev>
References: <323200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323200#issuecomment-2200101505
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to @matzf this is not supposed to happen, but this kind of error happens in the context of SCIONLab Vagrant deployments all the time, and is documented here https://docs.scionlab.org/content/faq/troubleshooting.html#border-router-fails-to-start

For now, we should keep it as a `RuntimeDirectory` in systemd until it can be demonstrated safe and to not lead to these issues, at which point switching back to `StateDirectory` is simple.

Matzf suggested it could be an issue with service start order, or waiting for interfaces/IPs. But that 0 byte file has me wondering if it's not just an issue in how the upstream code read/writes the files on disk.
