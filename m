From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Add patch to fix CVE-2025-52555
Date: Fri, 27 Jun 2025 00:42:44 +0000
Message-ID: <420380.c3010892106@nixpkgs.nixlore.dev>
In-Reply-To: <420380@nixpkgs.nixlore.dev>
References: <420380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420380#issuecomment-3010892106
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've [monkey-patched this PR into my private infra](https://git.shell.bsocat.net/infra/commit/?h=223e68c67e25ba9add57d9710953024b83632061) (IPv6 only) with [Ceph builds for 24.11](https://hydra.cloud.bsocat.net/build/319231) and [node builds including Ceph for 25.05](https://hydra.cloud.bsocat.net/build/319245) running on my Hydra.
Note that Ceph already has an [unrelated S3 patch on my end](https://git.shell.bsocat.net/infra/tree/overlay/default.nix?h=fd2267fd2cb1515b22186876e2d7e5179e1a5fc4#n15) (IPv6 only) so it won't match NixOS Hydra 100%.
Also note that builds are *x86_64-linux* only because I can't afford that kind of *aarch64* machine, so we'll have to rely on upstream Hydra catching this along the way I guess, unless you're already running that build.

I can only really confirm whether or not it's compiling for now since I don't use the fuse module, but I can probably just mount something using it tomorrow.
I haven't looked into it yet, but it sounds like the fix is client-side right?
That'd make the difference between having to update the server for testing this or whether I can just test using a client and then get the update via the merge, so it's just about how to test this on my end.
