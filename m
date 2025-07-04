From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.triton: 3.1.0 -> 3.3.1
Date: Fri, 04 Jul 2025 13:59:52 +0000
Message-ID: <419179.c3036379124@nixpkgs.nixlore.dev>
In-Reply-To: <419179@nixpkgs.nixlore.dev>
References: <419179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419179#issuecomment-3036379124
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage It seems torch is causing most/all of the other build failures. For me `nix build .#python312Packages.torch` builds successfully so I am confused why `python312Packages.torch (python312Packages.torchWithoutCuda, python312Packages.torchWithoutRocm)` is failing in the nixpkgs-review above. However `NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#python312Packages.torch` does fail to build for me as well, but the error seems unrelated to triton (full [log](https://github.com/user-attachments/files/21008598/log.txt)).
>
> ```c++
> nvcc error   : '"$CICC_PATH/cicc"' died due to signal 9 (Kill signal)
> [3863/7609] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/sparse/cuda/SparseSemiStructuredLinear.cu.o
> /build/pytorch/aten/src/ATen/core/IListRef_inl.h: In static member function ‘static c10::detail::IListRefConstRef<at::OptionalTensorRef> c10::detail::IListRefTagImpl<c10::IListRefTag::Boxed, at::OptionalTensorRef>::iterator_get(const c10::List<std::optional<at::Tensor> >::const_iterator&)’:
> /build/pytorch/aten/src/ATen/core/IListRef_inl.h:171:13: warning: possibly dangling reference to a temporary [-Wdangling-reference]
>   171 |     const auto& ivalue = (*it).get();
>       |             ^~~~~~
> /build/pytorch/aten/src/ATen/core/IListRef_inl.h:171:33: note: the temporary was destroyed at the end of the full expression ‘(& it)->c10::impl::ListIterator<std::optional<at::Tensor>, __gnu_cxx::__normal_iterator<c10::IValue*, std::vector<c10::IValue> > >::operator*().c10::impl::ListElementReference<std::optional<at::Tensor>, __gnu_cxx::__normal_iterator<c10::IValue*, std::vector<c10::IValue> > >::get()’
>   171 |     const auto& ivalue = (*it).get();
>       |                      ~~~~~~~~~~~^~
> [3867/7609] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/third_party/flash-attention/csrc/flash_attn/src/flash_bwd_hdim256_fp16_sm80.cu.o
> ninja: build stopped: subcommand failed.
> 
> ERROR Backend subprocess exited when trying to invoke build_wheel
> ```
>
> It seems to be just running out of memory, `journalctl -k` at the same time shows
>
> ```
> Jul 01 15:19:08 hima kernel: oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=nix-daemon.service,mems_allowed=0,global_oom,task_memcg=/system.slice/nix-daemon.service,task=cicc,pid=36385,uid=30001
> Jul 01 15:19:08 hima kernel: Out of memory: Killed process 36385 (cicc) total-vm:8552580kB, anon-rss:1904672kB, file-rss:1128kB, shmem-rss:0kB, UID:30001 pgtables:15536kB oom_score_adj:0
> Jul 01 15:19:50 hima kernel: oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=nix-daemon.service,mems_allowed=0,global_oom,task_memcg=/system.slice/nix-daemon.service,task=cicc,pid=36277,uid=30001
> Jul 01 15:19:50 hima kernel: Out of memory: Killed process 36277 (cicc) total-vm:8552580kB, anon-rss:1870220kB, file-rss:308kB, shmem-rss:0kB, UID:30001 pgtables:14316kB oom_score_adj:0
> ```
>
> I think you know the torch build better than me, but my understanding is that triton is just used for `torch.compile` at runtime for gpu (cuda or rocm, cpu does not use triton), and should not really affect the build. In my tests `torch-bin` also builds with the new triton and `torch.compile` works at runtime for both cuda and cpu.
>
> Do you have any idea why torch is failing to build with the new triton? I could try to lower the number of cores and see if the build succeeds, but with 8 cores it took 3 hours to get to 3867/7609 so if I halve the number of cores this will take around 12 hours of building, which is a bit annoying on my laptop.

Indeed, in this run, `torch` failed to build for an unrelated reason.
I was able to build most of consumer packages, so I am in favor of merging this update.

Thanks again for your work @stephen-huan!
