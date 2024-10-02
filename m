From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Wed, 02 Oct 2024 07:23:13 +0000
Message-ID: <342961.c2387794576@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#issuecomment-2387794576
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Full build log](https://privatebin.net/?25aea5fcc7104c21#2kdycmwvkmamCJzjAQEx4fSENyVa88dR1Rq85XhwWyj9)

[Other logs](https://github.com/restoration578/342961)

> Of course Nix plays a very large part in all of this.. for example the `ayatana-indicator-datetime` test failed because a directory it created via `mktemp` got wiped out of my `tmpfs /tmp` due to low memory..

[You could try and set](https://serverfault.com/questions/606185/how-does-vm-overcommit-memory-work)
```
boot.kernel.sysctl = { "vm.overcommit_memory" = 2; };
```
for the kernel to not overcommit memory and then kill the process, resulting in the directory getting wiped, if I understood that correctly.

Depending on what you value more, time or money, you could try a r8g.metal-24xl / r8g.metal-48xl for fast nixpkgs-review.
