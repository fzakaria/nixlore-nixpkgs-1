From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asitop -> macpm: fix python application build (Darwin-only) and migrate to maintained fork 'macpm'
Date: Sat, 12 Apr 2025 09:10:03 +0000
Message-ID: <397213.c2798749830@nixpkgs.nixlore.dev>
In-Reply-To: <397213@nixpkgs.nixlore.dev>
References: <397213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397213#issuecomment-2798749830
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Easy to see why it is failing](https://github.com/tlkh/asitop/blob/74ebe2cbc23d5b1eec874aebb1b9bacfe0e670cd/asitop/utils.py#L50) it just tries to remove all `asitop_powermetrics` temp files as the current user, an then below that creates the file as root. :-(

Workaround: start `asitop` as root.

That does point to a deeper problem though, that `powermetrics` is called in a way that writes to a file in /tmp that grows with about 1mb/minute, and which is not truncated while asitop is running or when it is killed / exited. 

That is a bad idea. And just as luck would have it: the main developer seems to have moved on.

There is a fork that fixes this and other problems here: https://github.com/visualcjy/macpm - maybe we should be packaging that instead?
