From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.composable_kernel: compress output
Date: Tue, 16 Apr 2024 07:43:42 +0000
Message-ID: <299589.c2058446953@nixpkgs.nixlore.dev>
In-Reply-To: <299589@nixpkgs.nixlore.dev>
References: <299589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299589#issuecomment-2058446953
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I made a mistake when testing this PR and this segfaults when properly tested with llama.cpp:
```
#0  0x00007fffec3bb452 in amd::Elf::getElfSize(void const*) () from /nix/store/md9m0qlr5qzv1yswqqhx4md4kj8njawf-clr-6.0.2/lib/libamdhip64.so.6
#1  0x00007fffec035025 in hip::CodeObject::ElfSize(void const*) () from /nix/store/md9m0qlr5qzv1yswqqhx4md4kj8njawf-clr-6.0.2/lib/libamdhip64.so.6
#2  0x00007fffec0b043e in hip::FatBinaryInfo::ExtractFatBinaryUsingCOMGR(std::vector<hip::Device*, std::allocator<hip::Device*> > const&) ()
   from /nix/store/md9m0qlr5qzv1yswqqhx4md4kj8njawf-clr-6.0.2/lib/libamdhip64.so.6
#3  0x00007fffec0b1b6e in hip::FatBinaryInfo::ExtractFatBinary(std::vector<hip::Device*, std::allocator<hip::Device*> > const&) () from /nix/store/md9m0qlr5qzv1yswqqhx4md4kj8njawf-clr-6.0.2/lib/libamdhip64.so.6
#4  0x00007fffec038add in hip::StatCO::digestFatBinary(void const*, hip::FatBinaryInfo*&) () from /nix/store/md9m0qlr5qzv1yswqqhx4md4kj8njawf-clr-6.0.2/lib/libamdhip64.so.6
#5  0x00007fffec276a2c in PlatformState::digestFatBinary(void const*, hip::FatBinaryInfo*&) () from /nix/store/md9m0qlr5qzv1yswqqhx4md4kj8njawf-clr-6.0.2/lib/libamdhip64.so.6
#6  0x00007fffec276430 in PlatformState::init() () from /nix/store/md9m0qlr5qzv1yswqqhx4md4kj8njawf-clr-6.0.2/lib/libamdhip64.so.6
#7  0x00007fffec04d0f6 in hip::init(bool*) () from /nix/store/md9m0qlr5qzv1yswqqhx4md4kj8njawf-clr-6.0.2/lib/libamdhip64.so.6
#8  0x00007fffec066dcd in void std::__invoke_impl<void, void (&)(bool*), bool*>(std::__invoke_other, void (&)(bool*), bool*&&) () from /nix/store/md9m0qlr5qzv1yswqqhx4md4kj8njawf-clr-6.0.2/lib/libamdhip64.so.6
#9  0x00007fffec066d9d in std::__invoke_result<void (&)(bool*), bool*>::type std::__invoke<void (&)(bool*), bool*>(void (&)(bool*), bool*&&) ()
   from /nix/store/md9m0qlr5qzv1yswqqhx4md4kj8njawf-clr-6.0.2/lib/libamdhip64.so.6
#10 0x00007fffec066d6c in std::call_once<void (&)(bool*), bool*>(std::once_flag&, void (&)(bool*), bool*&&)::{lambda()#1}::operator()() const ()
   from /nix/store/md9m0qlr5qzv1yswqqhx4md4kj8njawf-clr-6.0.2/lib/libamdhip64.so.6
#11 0x00007fffec066d44 in std::once_flag::_Prepare_execution::_Prepare_execution<std::call_once<void (&)(bool*), bool*>(std::once_flag&, void (&)(bool*), bool*&&)::{lambda()#1}>(void (&)(bool*))::{lambda()#1}::operator()() const () from /nix/store/md9m0qlr5qzv1yswqqhx4md4kj8njawf-clr-6.0.2/lib/libamdhip64.so.6
#12 0x00007fffec066d11 in std::once_flag::_Prepare_execution::_Prepare_execution<std::call_once<void (&)(bool*), bool*>(std::once_flag&, void (&)(bool*), bool*&&)::{lambda()#1}>(void (&)(bool*))::{lambda()#1}::__invoke() () from /nix/store/md9m0qlr5qzv1yswqqhx4md4kj8njawf-clr-6.0.2/lib/libamdhip64.so.6
#13 0x00007fffebbf50df in __pthread_once_slow () from /nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5/lib/libc.so.6
#14 0x00007fffec05e5eb in __gthread_once(int*, void (*)()) () from /nix/store/md9m0qlr5qzv1yswqqhx4md4kj8njawf-clr-6.0.2/lib/libamdhip64.so.6
#15 0x00007fffec061fe1 in void std::call_once<void (&)(bool*), bool*>(std::once_flag&, void (&)(bool*), bool*&&) () from /nix/store/md9m0qlr5qzv1yswqqhx4md4kj8njawf-clr-6.0.2/lib/libamdhip64.so.6
#16 0x00007fffec077144 in hipGetDeviceCount () from /nix/store/md9m0qlr5qzv1yswqqhx4md4kj8njawf-clr-6.0.2/lib/libamdhip64.so.6
#17 0x00007ffff6515442 in (anonymous namespace)::TensileHost::TensileHost() () from /nix/store/rydjpmr5awlzznyp4a1r3fhwvyb4gnaj-rocblas-6.0.2/lib/librocblas.so.4
#18 0x00007ffff65098de in (anonymous namespace)::get_library_and_adapter(std::shared_ptr<Tensile::MasterSolutionLibrary<Tensile::ContractionProblem, Tensile::ContractionSolution> >*, std::shared_ptr<hipDeviceProp_tR0600>*, int) () from /nix/store/rydjpmr5awlzznyp4a1r3fhwvyb4gnaj-rocblas-6.0.2/lib/librocblas.so.4
#19 0x00007ffff7e32d56 in ggml_cuda_init() () from /nix/store/9sq0q30g65xyd02yzvixfl39y6wdw5df-llama-cpp-rocm-0.0.0/lib/libllama.so
#20 0x00007ffff7e33399 in ggml_backend_cuda_get_device_count () from /nix/store/9sq0q30g65xyd02yzvixfl39y6wdw5df-llama-cpp-rocm-0.0.0/lib/libllama.so
#21 0x000055555559c31f in _GLOBAL__sub_I_llama_bench.cpp ()
#22 0x00007fffebb8c23e in __libc_start_main_impl () from /nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5/lib/libc.so.6
#23 0x0000555555572275 in _start ()
```
