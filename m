From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/userborn: explictly check that stage1 systemd is enabled
Date: Sun, 06 Oct 2024 19:37:01 +0000
Message-ID: <346402.r2350590278@nixpkgs.nixlore.dev>
In-Reply-To: <346402@nixpkgs.nixlore.dev>
References: <346402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346402#pullrequestreview-2350590278
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm opposed to this change. There is nothing that makes Userborn depend on systemd in initrd. I find it very weird to sort of force this dependency as a "shim" to enable compatibility with third party tools.

It is also pure coincidence that this makes it "work" with third party tools. If we ever change activation in systemd initrd (e.g. by moving it back into the init script of stage2) all of this will fall apart again.

cc @arianvp as this is something we have discussed
