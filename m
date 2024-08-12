From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ceph: lower memory requirements for tests
Date: Mon, 12 Aug 2024 19:31:37 +0000
Message-ID: <334192.c2284761486@nixpkgs.nixlore.dev>
In-Reply-To: <334192@nixpkgs.nixlore.dev>
References: <334192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334192#issuecomment-2284761486
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to figuring out my tablet has hardware virtualisation support I was actually able to run the tests for this and compared to the parent commit, the build with this lacks any memory pressure related logging, which is pretty much what the commit sets out to do, however it still crashes with OOM in the end, with the mgr using over half the memory available, and the OSDs being reasonably small (as was the case [in *some* of the upstream hydra logs](https://hydra.nixos.org/build/269001049/nixlog/1)).
This change is probably fine as it is, reducing memory footprint a tiny bit, or at least bounding it, but something else is going on that makes the mgr eat a lot of memory.
In my case this only happens after the pool creation was kicked off (i.e. one step later than the linked hydra log), at which point slow ops start being a problem, which shouldn't be with the disks being in tmpfs. I guess I'll leave this PR open for now.

Here's the log, just in case: [ceph-aarch64-bluestore.log](https://github.com/user-attachments/files/16591082/ceph-aarch64-bluestore.log)
