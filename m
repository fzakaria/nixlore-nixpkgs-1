From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libuv
Date: Tue, 04 Feb 2025 18:43:57 +0000
Message-ID: <378438.c2634782665@nixpkgs.nixlore.dev>
In-Reply-To: <378438@nixpkgs.nixlore.dev>
References: <378438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378438#issuecomment-2634782665
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My environment is a little complicated (nix sandbox -> podman -> lxc), but for anyone doing something similar, This specific issue can be also worked around by starting the podman container with `--cap-add=sys_nice` and also either running the lxc container in privileged mode or disabling the sandbox. Then `limits.cpu` in the lxd/incus container settings must be set to all of your cores. This is because when the cpuset is updated with (e.g. `pthread_setaffinity_np`), if the cpuset is larger than the lxc setting then it transparently only allows the proper number of allowed cores. But then when a test re-checks (e.g. `pthread_getaffinity_np`) that the cpuset matches what was set before, tests will fail.

I don't think setting thread affinity should be something considered allowed in the nix sandbox, as it can lead to such confusing situations as above.  I also expect this is not the only time this problem will come up. 

Edit: for instance, I  just ran into pulseaudio having a similar test.
