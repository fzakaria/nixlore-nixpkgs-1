From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: keep unsupported attributes, mark unsupported, explain why
Date: Sat, 25 Nov 2023 20:23:47 +0000
Message-ID: <266475.c1826413237@nixpkgs.nixlore.dev>
In-Reply-To: <266475@nixpkgs.nixlore.dev>
References: <266475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266475#issuecomment-1826413237
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more reflection on the TRT situation: it's different from `cuda_compat`.

We only enable `cuda_compat` for `aarch64-linux` hosts, and we presume them to be jetsons. We do so because nvidia just chooses not to ship `cuda_compat` for the consumer gpus and x86_64 hosts, although in principle the same hack would totally work on any platform. Any recent cudatoolkit release clearly corresponds to a version of cuda_compat, so it "exists". Albeit only buildable on certain platforms.

With TRT, there are cudatoolkit releases for which TRT isn't a thing (yet). We couldn't even assign the broken/fake derivation any meaningful version. However, I still don't feel like omitting the attribute is a good thing, because it breaks eval so easily. If we leave out `cudaPackages.tensorrt`, we've got to remove `python3Packages.tensorrt` as well. I just don't feel like it's the kind of thing we want to maintain really?
