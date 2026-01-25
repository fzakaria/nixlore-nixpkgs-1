From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot: add timeout option for devices
Date: Sun, 25 Jan 2026 06:23:40 +0000
Message-ID: <359882.c3796075132@nixpkgs.nixlore.dev>
In-Reply-To: <359882@nixpkgs.nixlore.dev>
References: <359882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359882#issuecomment-3796075132
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why a timeout of 1s on the reads? Wouldn't something like `read -t ${device.timeout} | timeout` work just the same? Or using `timeout`?

The 1s timeout existed before this change. Those loops are waiting for *either*
- user finishes typing password and presses enter, or
- decrypted device appears due to some other process

so it checks once every second by using a timeout of 1s
