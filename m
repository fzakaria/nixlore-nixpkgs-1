From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot: add timeout option for devices
Date: Fri, 29 Nov 2024 09:45:25 +0000
Message-ID: <359882.c2507441279@nixpkgs.nixlore.dev>
In-Reply-To: <359882@nixpkgs.nixlore.dev>
References: <359882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359882#issuecomment-2507441279
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why a timeout of 1s on the reads? Wouldn't something like `read -t ${device.timeout} | timeout` work just the same? Or using `timeout`?

Timeout on reads were added in a9d69a74d6edb6bcca29b1189d4bc3b203ecaf25, 6 years ago. Commit message states it was made for "reusing common cryptsetup invocation subexpressions".
For `askpass`, I made the same loop that was present already in `openCommand`.

I don't understand your second question. Snippet that you provided doesn't make sense, since `timeout` requires command as an argument to be executed with timeout.
