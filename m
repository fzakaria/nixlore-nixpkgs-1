From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ceph PyO3 tracking issue
Date: Mon, 27 Oct 2025 21:51:38 +0000
Message-ID: <380823.c3453468773@nixpkgs.nixlore.dev>
In-Reply-To: <380823@nixpkgs.nixlore.dev>
References: <380823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380823#issuecomment-3453468773
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One sleep later I looked into the upstream source to research the idea I raised in my last comment[^fold] and found that [the dashboard mgr module is disabled by default in the *cmake* configuration](https://github.com/ceph/ceph/blob/c92aebb279828e9c3c1f5d24613efca272649e62/src/pybind/mgr/CMakeLists.txt#L26), instead its subdirectory is unconditionally included.
*cephadm* is included in the regular list and thus also unconditionally included.
The *mgr* does [load every module which isn't disabled](https://github.com/ceph/ceph/blob/c92aebb279828e9c3c1f5d24613efca272649e62/src/mgr/PyModuleRegistry.cc#L231-L252) with no knobs to turn, which means we cannot really "disable" the conflicting modules at compile time.

My idea was something along the lines of having `enableMgrDashboard` and `enableMgrCephadm` and set `meta.broken = enableMgrDashboard && enableMgrCephadm`, however given we can't really write those flags (unless we were to `rm -rf` the corresponding module in *src/pybind/mgr/* or inject something into `mgr_disabled_modules`) this falls flat.

Next I'll look into backporting the patches.

[^fold]: I'll wrap that in a `details` thing to keep the issue more readable
