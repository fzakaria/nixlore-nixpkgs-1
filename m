From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Wed, 22 Jan 2025 10:23:17 +0000
Message-ID: <369777.c2606843434@nixpkgs.nixlore.dev>
In-Reply-To: <369777@nixpkgs.nixlore.dev>
References: <369777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369777#issuecomment-2606843434
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @emilazy @arachnist

`ceph` build is broken again this morning on nixpkgs-unstable (I have it as a dependency of `samba4full`):
```
error: builder for '/nix/store/lmnvsg49akzmvwj417zgm7gk5qnzs458-ceph-19.2.0.drv' failed with exit code 2;ild.Tasks.Git-1.1.0-beta-20206-02
       last 25 log lines:
       >                  from /build/ceph-19.2.0/src/common/debug.h:18,
       >                  from /build/ceph-19.2.0/src/tools/rbd_mirror/image_sync/SyncPointPruneRequest.cc:5:
       > /build/ceph-19.2.0/src/common/ceph_context.h: In member function 'void ceph::common::CephContext::set_mon_addrs(const std::vector<entity_addrvec_t>&)':
       > /build/ceph-19.2.0/src/common/ceph_context.h:285:26: warning: 'void std::atomic_store_explicit(shared_ptr<_Tp>*, shared_ptr<_Tp>, memory_order) [with _Tp = vector<entity_addrvec_t>]' is deprecated: use 'std::atomic<std::shared_ptr<T>>' instead [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
       >   285 |     atomic_store_explicit(&_mon_addrs, std::move(ptr), std::memory_order_relaxed);
       >       |     ~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > In file included from /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/memory:81,
       >                  from /build/ceph-19.2.0/src/include/buffer.h:44,
       >                  from /build/ceph-19.2.0/src/cls/rbd/cls_rbd_types.h:8,
       >                  from /build/ceph-19.2.0/src/tools/rbd_mirror/image_sync/Types.h:7,
       >                  from /build/ceph-19.2.0/src/tools/rbd_mirror/image_sync/SyncPointPruneRequest.h:7,
       >                  from /build/ceph-19.2.0/src/tools/rbd_mirror/image_sync/SyncPointPruneRequest.cc:4:
       > /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/bits/shared_ptr_atomic.h:173:5: note: declared here
       >   173 |     atomic_store_explicit(shared_ptr<_Tp>* __p, shared_ptr<_Tp> __r,
       >       |     ^~~~~~~~~~~~~~~~~~~~~
       > /build/ceph-19.2.0/src/common/ceph_context.h: In member function 'std::shared_ptr<std::vector<entity_addrvec_t> > ceph::common::CephContext::get_mon_addrs() const':
       > /build/ceph-19.2.0/src/common/ceph_context.h:288:36: warning: 'std::shared_ptr<_Tp> std::atomic_load_explicit(const shared_ptr<_Tp>*, memory_order) [with _Tp = vector<entity_addrvec_t>]' is deprecated: use 'std::atomic<std::shared_ptr<T>>' instead [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
       >   288 |     auto ptr = atomic_load_explicit(&_mon_addrs, std::memory_order_relaxed);
       >       |                ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/bits/shared_ptr_atomic.h:133:5: note: declared here
       >   133 |     atomic_load_explicit(const shared_ptr<_Tp>* __p, memory_order)
       >       |     ^~~~~~~~~~~~~~~~~~~~
       > [ 34%] Linking CXX static library ../../../lib/librbd_mirror_internal.a
       > [ 34%] Built target rbd_mirror_internal
       > make: *** [Makefile:146: all] Error 2
```
