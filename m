From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel-launcher: init at 7.8.0
Date: Wed, 13 Nov 2024 13:53:16 +0000
Message-ID: <321115.c2473684635@nixpkgs.nixlore.dev>
In-Reply-To: <321115@nixpkgs.nixlore.dev>
References: <321115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321115#issuecomment-2473684635
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to get everything working *except* for the ParaLLEl frontend — it segfaults somewhere within Vulkan and it could just be a NVIDIA driver bug on my part. Note that by default Parallel Launcher does not report *any* errors coming from RetroArch so you need to manually compile the parallel-n64-next libretro core *with debug symbols* and run lldb on retroarch directly :(
```nix
  # Converts a version string like x.y.z to vx.y-z
  reformatVersion = v:
    let
      versionParts = lib.splitVersion v;
    in
    "v${lib.concatStringsSep "." (lib.init versionParts)}-${lib.last versionParts}";

  parallel-n64-next = libretro.parallel-n64.overrideAttrs (final: prev: {
    pname = "libretro-parallel-n64-next";
    version = "2.19.0";
    src = fetchFromGitLab {
      owner = "parallel-launcher";
      repo = "parallel-n64";
      rev = reformatVersion final.version;
      hash = "sha256-I+wYurK27aORCkGY6Yz2aJvOjI8aXTR4F9tN6mLPQ6U=";
    };
    installPhase = ''
      install -Dm644 parallel_n64_debug_libretro${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/retroarch/cores/parallel_n64_next_libretro${stdenv.hostPlatform.extensions.sharedLibrary}
    '';
    buildInputs = prev.buildInputs ++ [
      vulkan-volk
      vulkan-headers
    ];
    makeFlags = prev.makeFlags ++ [
      "HAVE_VULKAN_DEBUG=1"
      "WITH_DYNAREC=x86_64"
      "HAVE_THR_AL=1"
    ];
    separateDebugInfo = true;
  });
```
```console
Process 494163 stopped
* thread #1, name = '..retroarch-wra', stop reason = signal SIGSEGV: address not mapped to object (fault address: 0x190c)
    frame #0: 0x00007fffa103bb4b parallel_n64_next_libretro.so`Vulkan::Device::create_buffer(Vulkan::BufferCreateInfo const&, void const*) (.localalias) at device.cpp:4155:6
(lldb) di
parallel_n64_next_libretro.so`Vulkan::Device::create_buffer(Vulkan::BufferCreateInfo const&, void const*) (.localalias):
    0x7fffa103ba60 <+0>:    pushq  %r15
    0x7fffa103ba62 <+2>:    pxor   %xmm0, %xmm0
    0x7fffa103ba66 <+6>:    pushq  %r14
    0x7fffa103ba68 <+8>:    pushq  %r13
    0x7fffa103ba6a <+10>:   movq   %rcx, %r13
    0x7fffa103ba6d <+13>:   pushq  %r12
    0x7fffa103ba6f <+15>:   movq   %rdi, %r12
    0x7fffa103ba72 <+18>:   pushq  %rbp
    0x7fffa103ba73 <+19>:   movq   %rdx, %rbp
    0x7fffa103ba76 <+22>:   pushq  %rbx
    0x7fffa103ba77 <+23>:   movq   %rsi, %rbx
    0x7fffa103ba7a <+26>:   subq   $0x168, %rsp ; imm = 0x168
    0x7fffa103ba81 <+33>:   movzbl 0x14(%rdx), %r14d
    0x7fffa103ba86 <+38>:   movq   %fs:0x28, %rax
    0x7fffa103ba8f <+47>:   movq   %rax, 0x158(%rsp)
    0x7fffa103ba97 <+55>:   xorl   %eax, %eax
    0x7fffa103ba99 <+57>:   movaps %xmm0, 0xd0(%rsp)
    0x7fffa103baa1 <+65>:   andl   $0x1, %r14d
    0x7fffa103baa5 <+69>:   testq  %rcx, %rcx
    0x7fffa103baa8 <+72>:   movaps %xmm0, 0xe0(%rsp)
    0x7fffa103bab0 <+80>:   movaps %xmm0, 0xf0(%rsp)
    0x7fffa103bab8 <+88>:   setne  0x8(%rsp)
    0x7fffa103babd <+93>:   je     0x7fffa103bb30 ; <+208>
    0x7fffa103babf <+95>:   testb  %r14b, %r14b
    0x7fffa103bac2 <+98>:   je     0x7fffa103bb30 ; <+208>
    0x7fffa103bac4 <+100>:  movq   0x583f0d(%rip), %rbx
    0x7fffa103bacb <+107>:  leaq   0x368e8e(%rip), %rdx
    0x7fffa103bad2 <+114>:  movl   $0x2, %esi
    0x7fffa103bad7 <+119>:  movq   (%rbx), %rdi
    0x7fffa103bada <+122>:  callq  0x7fffa0e74cb0 ; symbol stub for: __fprintf_chk
    0x7fffa103badf <+127>:  movq   (%rbx), %rdi
    0x7fffa103bae2 <+130>:  callq  0x7fffa0e74970 ; symbol stub for: fflush
    0x7fffa103bae7 <+135>:  movq   $0x0, (%r12)
    0x7fffa103baef <+143>:  movq   0x158(%rsp), %rax
    0x7fffa103baf7 <+151>:  subq   %fs:0x28, %rax
    0x7fffa103bb00 <+160>:  jne    0x7fffa103c2d8 ; <+2168>
    0x7fffa103bb06 <+166>:  addq   $0x168, %rsp ; imm = 0x168
    0x7fffa103bb0d <+173>:  movq   %r12, %rax
    0x7fffa103bb10 <+176>:  popq   %rbx
    0x7fffa103bb11 <+177>:  popq   %rbp
    0x7fffa103bb12 <+178>:  popq   %r12
    0x7fffa103bb14 <+180>:  popq   %r13
    0x7fffa103bb16 <+182>:  popq   %r14
    0x7fffa103bb18 <+184>:  popq   %r15
    0x7fffa103bb1a <+186>:  xorl   %edx, %edx
    0x7fffa103bb1c <+188>:  xorl   %ecx, %ecx
    0x7fffa103bb1e <+190>:  xorl   %esi, %esi
    0x7fffa103bb20 <+192>:  xorl   %edi, %edi
    0x7fffa103bb22 <+194>:  xorl   %r8d, %r8d
    0x7fffa103bb25 <+197>:  xorl   %r9d, %r9d
    0x7fffa103bb28 <+200>:  retq
    0x7fffa103bb29 <+201>:  nopl   (%rax)
    0x7fffa103bb30 <+208>:  movq   0x8(%rbp), %rax
    0x7fffa103bb34 <+212>:  pxor   %xmm0, %xmm0
    0x7fffa103bb38 <+216>:  movl   $0x0, 0x134(%rsp)
    0x7fffa103bb43 <+227>:  movups %xmm0, 0x114(%rsp)
->  0x7fffa103bb4b <+235>:  movl   0x190c(%rbx), %esi
    0x7fffa103bb51 <+241>:  movl   0x1910(%rbx), %edi
    0x7fffa103bb57 <+247>:  movq   %rax, 0x118(%rsp)
    0x7fffa103bb5f <+255>:  movl   0x10(%rbp), %eax
    0x7fffa103bb62 <+258>:  movups %xmm0, 0x104(%rsp)
    0x7fffa103bb6a <+266>:  movups %xmm0, 0x124(%rsp)
    0x7fffa103bb72 <+274>:  orl    $0x3, %eax
    0x7fffa103bb75 <+277>:  movq   0x190c(%rbx), %xmm0
    0x7fffa103bb7d <+285>:  movl   %eax, 0x120(%rsp)
    0x7fffa103bb84 <+292>:  movl   0x1914(%rbx), %eax
    0x7fffa103bb8a <+298>:  pshufd $0xe5, %xmm0, %xmm1 ; xmm1 = xmm0[1,1,2,3]
    0x7fffa103bb8f <+303>:  movd   %xmm0, %ecx
    0x7fffa103bb93 <+307>:  movd   %xmm1, %edx
    0x7fffa103bb97 <+311>:  movl   $0xc, 0x100(%rsp)
    0x7fffa103bba2 <+322>:  cmpl   %ecx, %edx
    0x7fffa103bba4 <+324>:  je     0x7fffa103bcb0 ; <+592>
    0x7fffa103bbaa <+330>:  movq   0x34fce7(%rip), %rdx
    0x7fffa103bbb1 <+337>:  movq   %xmm0, 0x138(%rsp)
    0x7fffa103bbba <+346>:  movq   %rdx, 0x124(%rsp)
    0x7fffa103bbc2 <+354>:  cmpl   %eax, %esi
    0x7fffa103bbc4 <+356>:  je     0x7fffa103bbd8 ; <+376>
    0x7fffa103bbc6 <+358>:  movl   $0x8, %edx
    0x7fffa103bbcb <+363>:  movl   $0x3, %ecx
    0x7fffa103bbd0 <+368>:  cmpl   %eax, %edi
    0x7fffa103bbd2 <+370>:  jne    0x7fffa103bcd6 ; <+630>
    0x7fffa103bbd8 <+376>:  leaq   0x138(%rsp), %rax
    0x7fffa103bbe0 <+384>:  movq   %rax, 0x130(%rsp)
    0x7fffa103bbe8 <+392>:  movq   0x18(%rbx), %rax
    0x7fffa103bbec <+396>:  xorl   %edx, %edx
    0x7fffa103bbee <+398>:  movq   0x10(%rbx), %rdi
    0x7fffa103bbf2 <+402>:  leaq   0x58(%rsp), %rcx
    0x7fffa103bbf7 <+407>:  leaq   0x100(%rsp), %rsi
    0x7fffa103bbff <+415>:  callq  *0x190(%rax)
    0x7fffa103bc05 <+421>:  testl  %eax, %eax
    0x7fffa103bc07 <+423>:  jne    0x7fffa103bc9a ; <+570>
    0x7fffa103bc0d <+429>:  movq   0x18(%rbx), %rax
    0x7fffa103bc11 <+433>:  movq   0x10(%rbx), %rdi
    0x7fffa103bc15 <+437>:  leaq   0x70(%rsp), %rdx
    0x7fffa103bc1a <+442>:  movq   0x58(%rsp), %rsi
    0x7fffa103bc1f <+447>:  callq  *0x2f0(%rax)
    0x7fffa103bc25 <+453>:  movl   (%rbp), %esi
    0x7fffa103bc28 <+456>:  movl   0x80(%rsp), %edx
    0x7fffa103bc2f <+463>:  movq   %rbx, %rdi
    0x7fffa103bc32 <+466>:  callq  0x7fffa1028c70 ; Vulkan::Device::find_memory_type at device.cpp:2817:1
    0x7fffa103bc37 <+471>:  movl   %eax, %r15d
    0x7fffa103bc3a <+474>:  cmpl   $-0x1, %r15d
    0x7fffa103bc3e <+478>:  je     0x7fffa103bcf0 ; <+656>
    0x7fffa103bc44 <+484>:  movl   0x78(%rsp), %edx
    0x7fffa103bc48 <+488>:  movl   0x70(%rsp), %esi
    0x7fffa103bc4c <+492>:  xorl   %r8d, %r8d
    0x7fffa103bc4f <+495>:  movl   %r15d, %ecx
    0x7fffa103bc52 <+498>:  leaq   0xd0(%rsp), %rax
    0x7fffa103bc5a <+506>:  leaq   0x1028(%rbx), %rdi
    0x7fffa103bc61 <+513>:  movq   %rax, %r9
    0x7fffa103bc64 <+516>:  movq   %rdi, 0x20(%rsp)
    0x7fffa103bc69 <+521>:  movq   %rax, 0x18(%rsp)
    0x7fffa103bc6e <+526>:  callq  0x7fffa1053100 ; Vulkan::DeviceAllocator::allocate at memory_allocator.cpp:377:1
    0x7fffa103bc73 <+531>:  testb  %al, %al
    0x7fffa103bc75 <+533>:  jne    0x7fffa103bd48 ; <+744>
    0x7fffa103bc7b <+539>:  cmpl   $0x1, (%rbp)
    0x7fffa103bc7f <+543>:  je     0x7fffa103bff0 ; <+1424>
    0x7fffa103bc85 <+549>:  movq   0x18(%rbx), %rax
    0x7fffa103bc89 <+553>:  movq   0x10(%rbx), %rdi
    0x7fffa103bc8d <+557>:  xorl   %edx, %edx
    0x7fffa103bc8f <+559>:  movq   0x58(%rsp), %rsi
    0x7fffa103bc94 <+564>:  callq  *0x228(%rax)
    0x7fffa103bc9a <+570>:  movq   $0x0, (%r12)
    0x7fffa103bca2 <+578>:  jmp    0x7fffa103baef ; <+143>
    0x7fffa103bca7 <+583>:  nopw   (%rax,%rax)
    0x7fffa103bcb0 <+592>:  cmpl   %eax, %edx
    0x7fffa103bcb2 <+594>:  je     0x7fffa103bbe8 ; <+392>
    0x7fffa103bcb8 <+600>:  movl   $0x1, 0x124(%rsp)
    0x7fffa103bcc3 <+611>:  movl   $0x4, %edx
    0x7fffa103bcc8 <+616>:  movl   $0x2, %ecx
    0x7fffa103bccd <+621>:  movd   %xmm1, 0x138(%rsp)
    0x7fffa103bcd6 <+630>:  movl   %ecx, 0x128(%rsp)
    0x7fffa103bcdd <+637>:  movl   %eax, 0x138(%rsp,%rdx)
    0x7fffa103bce4 <+644>:  jmp    0x7fffa103bbd8 ; <+376>
    0x7fffa103bce9 <+649>:  nopl   (%rax)
    0x7fffa103bcf0 <+656>:  movq   0x583ce1(%rip), %rbp
    0x7fffa103bcf7 <+663>:  leaq   0x3685f2(%rip), %rdx
    0x7fffa103bcfe <+670>:  movl   $0x2, %esi
    0x7fffa103bd03 <+675>:  xorl   %eax, %eax
    0x7fffa103bd05 <+677>:  movq   (%rbp), %rdi
    0x7fffa103bd09 <+681>:  callq  0x7fffa0e74cb0 ; symbol stub for: __fprintf_chk
    0x7fffa103bd0e <+686>:  movq   (%rbp), %rdi
    0x7fffa103bd12 <+690>:  callq  0x7fffa0e74970 ; symbol stub for: fflush
    0x7fffa103bd17 <+695>:  jmp    0x7fffa103bc85 ; <+549>
    0x7fffa103bd1c <+700>:  movq   0x18(%rsp), %r9
    0x7fffa103bd21 <+705>:  movl   0x78(%rsp), %edx
    0x7fffa103bd25 <+709>:  xorl   %r8d, %r8d
    0x7fffa103bd28 <+712>:  movl   %r15d, %ecx
    0x7fffa103bd2b <+715>:  movl   0x70(%rsp), %esi
    0x7fffa103bd2f <+719>:  movq   0x20(%rsp), %rdi
    0x7fffa103bd34 <+724>:  callq  0x7fffa1053100 ; Vulkan::DeviceAllocator::allocate at memory_allocator.cpp:377:1
    0x7fffa103bd39 <+729>:  testb  %al, %al
    0x7fffa103bd3b <+731>:  je     0x7fffa103bc85 ; <+549>
    0x7fffa103bd41 <+737>:  nopl   (%rax)
    0x7fffa103bd48 <+744>:  movq   0x18(%rbx), %rax
    0x7fffa103bd4c <+748>:  movl   0xf0(%rsp), %ecx
    0x7fffa103bd53 <+755>:  movq   0x10(%rbx), %rdi
    0x7fffa103bd57 <+759>:  movq   0xd0(%rsp), %rdx
    0x7fffa103bd5f <+767>:  movq   0x58(%rsp), %rsi
    0x7fffa103bd64 <+772>:  callq  *0x20(%rax)
    0x7fffa103bd67 <+775>:  testl  %eax, %eax
    0x7fffa103bd69 <+777>:  jne    0x7fffa103bf70 ; <+1296>
    0x7fffa103bd6f <+783>:  movq   0x10(%rbp), %rax
    0x7fffa103bd73 <+787>:  movdqu (%rbp), %xmm2
    0x7fffa103bd78 <+792>:  movq   %rax, 0xa0(%rsp)
    0x7fffa103bd80 <+800>:  leaq   0xbb0(%rbx), %rax
    0x7fffa103bd87 <+807>:  movq   %rax, %rdi
    0x7fffa103bd8a <+810>:  orl    $0x3, 0xa0(%rsp)
    0x7fffa103bd92 <+818>:  movq   %rax, 0x38(%rsp)
    0x7fffa103bd97 <+823>:  movaps %xmm2, 0x90(%rsp)
    0x7fffa103bd9f <+831>:  callq  0x7fffa0e74b30 ; symbol stub for: pthread_mutex_lock
    0x7fffa103bda4 <+836>:  testl  %eax, %eax
    0x7fffa103bda6 <+838>:  jne    0x7fffa103c2dd ; <+2173>
    0x7fffa103bdac <+844>:  movq   0xb88(%rbx), %rax
    0x7fffa103bdb3 <+851>:  cmpq   0xb80(%rbx), %rax
    0x7fffa103bdba <+858>:  je     0x7fffa103c0d0 ; <+1648>
    0x7fffa103bdc0 <+864>:  movq   -0x8(%rax), %rdi
    0x7fffa103bdc4 <+868>:  subq   $0x8, %rax
    0x7fffa103bdc8 <+872>:  movq   0x18(%rsp), %rcx
    0x7fffa103bdcd <+877>:  movq   %rbx, %rsi
    0x7fffa103bdd0 <+880>:  movq   %rax, 0xb88(%rbx)
    0x7fffa103bdd7 <+887>:  movq   0x58(%rsp), %rdx
    0x7fffa103bddc <+892>:  leaq   0x90(%rsp), %r8
    0x7fffa103bde4 <+900>:  movq   %rdi, 0x28(%rsp)
    0x7fffa103bde9 <+905>:  callq  0x7fffa100d5f0 ; Vulkan::Buffer::Buffer at buffer.cpp:28:1
    0x7fffa103bdee <+910>:  movq   0x38(%rsp), %rdi
    0x7fffa103bdf3 <+915>:  callq  0x7fffa0e745b0 ; symbol stub for: pthread_mutex_unlock
    0x7fffa103bdf8 <+920>:  movl   (%rbp), %eax
    0x7fffa103bdfb <+923>:  orb    0x8(%rsp), %r14b
    0x7fffa103be00 <+928>:  testl  %eax, %eax
    0x7fffa103be02 <+930>:  jne    0x7fffa103bf88 ; <+1320>
    0x7fffa103be08 <+936>:  testb  %r14b, %r14b
    0x7fffa103be0b <+939>:  je     0x7fffa103bf58 ; <+1272>
    0x7fffa103be11 <+945>:  testb  $0x2, 0x4c(%rbx,%r15,8)
    0x7fffa103be17 <+951>:  jne    0x7fffa103bf8d ; <+1325>
    0x7fffa103be1d <+957>:  movq   $0x0, 0x60(%rsp)
    0x7fffa103be26 <+966>:  testq  %r13, %r13
    0x7fffa103be29 <+969>:  je     0x7fffa103c232 ; <+2002>
    0x7fffa103be2f <+975>:  movq   0x10(%rbp), %rax
    0x7fffa103be33 <+979>:  movdqu (%rbp), %xmm3
    0x7fffa103be38 <+984>:  movq   %r13, %rcx
    0x7fffa103be3b <+987>:  movq   %rbx, %rsi
    0x7fffa103be3e <+990>:  leaq   0x68(%rsp), %r15
    0x7fffa103be43 <+995>:  movq   %rax, 0xc0(%rsp)
    0x7fffa103be4b <+1003>: leaq   0xb0(%rsp), %rax
    0x7fffa103be53 <+1011>: movq   %r15, %rdi
    0x7fffa103be56 <+1014>: movq   %rax, %rdx
    0x7fffa103be59 <+1017>: movaps %xmm3, 0xb0(%rsp)
    0x7fffa103be61 <+1025>: movq   %rax, 0x8(%rsp)
    0x7fffa103be66 <+1030>: movl   $0x3, 0xb0(%rsp)
    0x7fffa103be71 <+1041>: callq  0x7fffa103ba60 ; <+0>
    0x7fffa103be76 <+1046>: movq   0x68(%rsp), %r14
    0x7fffa103be7b <+1051>: leaq   0x341eb6(%rip), %rdx
    0x7fffa103be82 <+1058>: movq   %rbx, %rdi
    0x7fffa103be85 <+1061>: movq   %r14, %rsi
    0x7fffa103be88 <+1064>: callq  0x7fffa1029ae0 ; Vulkan::Device::set_name at device.cpp:4614:1
    0x7fffa103be8d <+1069>: callq  0x7fffa10665d0 ; Vulkan::get_current_thread_index at thread_id.cpp:31:1
    0x7fffa103be92 <+1074>: leaq   0x14b0(%rbx), %r13
    0x7fffa103be99 <+1081>: movl   %eax, %ebp
    0x7fffa103be9b <+1083>: movq   %r13, %rdi
    0x7fffa103be9e <+1086>: callq  0x7fffa0e74b30 ; symbol stub for: pthread_mutex_lock
    0x7fffa103bea3 <+1091>: movl   %eax, %edi
    0x7fffa103bea5 <+1093>: testl  %eax, %eax
    0x7fffa103bea7 <+1095>: jne    0x7fffa103c2f7 ; <+2199>
    0x7fffa103bead <+1101>: xorl   %r8d, %r8d
    0x7fffa103beb0 <+1104>: movl   $0x3, %ecx
    0x7fffa103beb5 <+1109>: movl   %ebp, %edx
    0x7fffa103beb7 <+1111>: movq   %rbx, %rsi
    0x7fffa103beba <+1114>: movq   %r15, %rdi
    0x7fffa103bebd <+1117>: callq  0x7fffa102d460 ; Vulkan::Device::request_command_buffer_nolock(unsigned int, Vulkan::CommandBuffer::Type, bool) (.localalias)
    0x7fffa103bec2 <+1122>: movq   0x68(%rsp), %rbp
    0x7fffa103bec7 <+1127>: movq   %r13, %rdi
    0x7fffa103beca <+1130>: callq  0x7fffa0e745b0 ; symbol stub for: pthread_mutex_unlock
    0x7fffa103becf <+1135>: xorl   %edx, %edx
    0x7fffa103bed1 <+1137>: leaq   0x341e7d(%rip), %rsi
    0x7fffa103bed8 <+1144>: movq   %rbp, %rdi
    0x7fffa103bedb <+1147>: movq   %rbp, 0x60(%rsp)
    0x7fffa103bee0 <+1152>: callq  0x7fffa101bdc0 ; Vulkan::CommandBuffer::begin_region at command_buffer.cpp:2377:1
    0x7fffa103bee5 <+1157>: movq   0x28(%rsp), %rsi
    0x7fffa103beea <+1162>: movq   %r14, %rdx
    0x7fffa103beed <+1165>: movq   %rbp, %rdi
    0x7fffa103bef0 <+1168>: callq  0x7fffa100e810 ; Vulkan::CommandBuffer::copy_buffer at command_buffer.cpp:82:1
    0x7fffa103bef5 <+1173>: movq   %rbp, %rdi
    0x7fffa103bef8 <+1176>: callq  0x7fffa101bec0 ; Vulkan::CommandBuffer::end_region at command_buffer.cpp:2417:6
    0x7fffa103befd <+1181>: testq  %r14, %r14
    0x7fffa103bf00 <+1184>: je     0x7fffa103bf12 ; <+1202>
    0x7fffa103bf02 <+1186>: lock
    0x7fffa103bf03 <+1187>: subq   $0x1, (%r14)
    0x7fffa103bf07 <+1191>: je     0x7fffa103c2c8 ; <+2152>
    0x7fffa103bf0d <+1197>: movq   0x60(%rsp), %rbp
    0x7fffa103bf12 <+1202>: movq   %r13, %rdi
    0x7fffa103bf15 <+1205>: callq  0x7fffa0e74b30 ; symbol stub for: pthread_mutex_lock
    0x7fffa103bf1a <+1210>: testl  %eax, %eax
    0x7fffa103bf1c <+1212>: jne    0x7fffa103c30f ; <+2223>
    0x7fffa103bf22 <+1218>: movl   0x120(%rsp), %edx
    0x7fffa103bf29 <+1225>: leaq   0x60(%rsp), %rsi
    0x7fffa103bf2e <+1230>: movl   $0x1, %ecx
    0x7fffa103bf33 <+1235>: movq   %rbx, %rdi
    0x7fffa103bf36 <+1238>: callq  0x7fffa10356b0 ; Vulkan::Device::submit_staging(Util::IntrusivePtr<Vulkan::CommandBuffer>&, unsigned int, bool) (.localalias)
    0x7fffa103bf3b <+1243>: movq   %r13, %rdi
    0x7fffa103bf3e <+1246>: callq  0x7fffa0e745b0 ; symbol stub for: pthread_mutex_unlock
    0x7fffa103bf43 <+1251>: testq  %rbp, %rbp
    0x7fffa103bf46 <+1254>: je     0x7fffa103bf58 ; <+1272>
    0x7fffa103bf48 <+1256>: lock
    0x7fffa103bf49 <+1257>: subq   $0x1, (%rbp)
    0x7fffa103bf4e <+1262>: je     0x7fffa103c2b6 ; <+2134>
    0x7fffa103bf54 <+1268>: nopl   (%rax)
    0x7fffa103bf58 <+1272>: movq   0x28(%rsp), %rax
    0x7fffa103bf5d <+1277>: movq   %rax, (%r12)
    0x7fffa103bf61 <+1281>: jmp    0x7fffa103baef ; <+143>
    0x7fffa103bf66 <+1286>: nopw   %cs:(%rax,%rax)
    0x7fffa103bf70 <+1296>: movq   0x20(%rsp), %rsi
    0x7fffa103bf75 <+1301>: movq   0x18(%rsp), %rdi
    0x7fffa103bf7a <+1306>: callq  0x7fffa10526a0 ; Vulkan::DeviceAllocation::free_immediate at memory_allocator.cpp:51:1
    0x7fffa103bf7f <+1311>: jmp    0x7fffa103bc85 ; <+549>
    0x7fffa103bf84 <+1316>: nopl   (%rax)
    0x7fffa103bf88 <+1320>: testb  %r14b, %r14b
    0x7fffa103bf8b <+1323>: je     0x7fffa103bf58 ; <+1272>
    0x7fffa103bf8d <+1325>: movl   0xf8(%rsp), %r8d
    0x7fffa103bf95 <+1333>: movq   0x18(%rsp), %rsi
    0x7fffa103bf9a <+1338>: xorl   %ecx, %ecx
    0x7fffa103bf9c <+1340>: movl   $0x1, %edx
    0x7fffa103bfa1 <+1345>: movq   0x20(%rsp), %rdi
    0x7fffa103bfa6 <+1350>: callq  0x7fffa10513e0 ; Vulkan::DeviceAllocator::map_memory at memory_allocator.cpp:451:1
    0x7fffa103bfab <+1355>: movq   %rax, %rdi
    0x7fffa103bfae <+1358>: testq  %rax, %rax
    0x7fffa103bfb1 <+1361>: je     0x7fffa103c1d8 ; <+1912>
    0x7fffa103bfb7 <+1367>: movq   0x8(%rbp), %rdx
    0x7fffa103bfbb <+1371>: testq  %r13, %r13
    0x7fffa103bfbe <+1374>: je     0x7fffa103c213 ; <+1971>
    0x7fffa103bfc4 <+1380>: movq   %r13, %rsi
    0x7fffa103bfc7 <+1383>: callq  0x7fffa0e74670 ; symbol stub for: memcpy
    0x7fffa103bfcc <+1388>: movl   0xf8(%rsp), %r8d
    0x7fffa103bfd4 <+1396>: movq   0x18(%rsp), %rsi
    0x7fffa103bfd9 <+1401>: xorl   %ecx, %ecx
    0x7fffa103bfdb <+1403>: movl   $0x1, %edx
    0x7fffa103bfe0 <+1408>: movq   0x20(%rsp), %rdi
    0x7fffa103bfe5 <+1413>: callq  0x7fffa10514d0 ; Vulkan::DeviceAllocator::unmap_memory at memory_allocator.cpp:479:1
    0x7fffa103bfea <+1418>: jmp    0x7fffa103bf58 ; <+1272>
    0x7fffa103bfef <+1423>: nop
    0x7fffa103bff0 <+1424>: movq   0x5839e1(%rip), %rax
    0x7fffa103bff7 <+1431>: leaq   0x36899a(%rip), %rdx
    0x7fffa103bffe <+1438>: movl   $0x2, %esi
    0x7fffa103c003 <+1443>: movq   (%rax), %rdi
    0x7fffa103c006 <+1446>: xorl   %eax, %eax
    0x7fffa103c008 <+1448>: callq  0x7fffa0e74cb0 ; symbol stub for: __fprintf_chk
    0x7fffa103c00d <+1453>: movq   0x5839c4(%rip), %rax
    0x7fffa103c014 <+1460>: movq   (%rax), %rdi
    0x7fffa103c017 <+1463>: callq  0x7fffa0e74970 ; symbol stub for: fflush
    0x7fffa103c01c <+1468>: movq   0x34fcad(%rip), %rax
    0x7fffa103c023 <+1475>: movl   0x48(%rbx), %esi
    0x7fffa103c026 <+1478>: movl   $0x2, 0x150(%rsp)
    0x7fffa103c031 <+1489>: movl   0x80(%rsp), %ecx
    0x7fffa103c038 <+1496>: leaq   0x148(%rsp), %r8
    0x7fffa103c040 <+1504>: leaq   0x154(%rsp), %rdx
    0x7fffa103c048 <+1512>: movq   %rax, 0x148(%rsp)
    0x7fffa103c050 <+1520>: testl  %esi, %esi
    0x7fffa103c052 <+1522>: je     0x7fffa103c0ba ; <+1626>
    0x7fffa103c054 <+1524>: xorl   %eax, %eax
    0x7fffa103c056 <+1526>: nopw   %cs:(%rax,%rax)
    0x7fffa103c060 <+1536>: btl    %eax, %ecx
    0x7fffa103c063 <+1539>: movl   %eax, %r15d
    0x7fffa103c066 <+1542>: jae    0x7fffa103c07c ; <+1564>
    0x7fffa103c068 <+1544>: movl   (%r8), %edi
    0x7fffa103c06b <+1547>: movl   0x4c(%rbx,%rax,8), %r9d
    0x7fffa103c070 <+1552>: andl   %edi, %r9d
    0x7fffa103c073 <+1555>: cmpl   %r9d, %edi
    0x7fffa103c076 <+1558>: je     0x7fffa103bd1c ; <+700>
    0x7fffa103c07c <+1564>: addq   $0x1, %rax
    0x7fffa103c080 <+1568>: cmpq   %rax, %rsi
    0x7fffa103c083 <+1571>: jne    0x7fffa103c060 ; <+1536>
    0x7fffa103c085 <+1573>: addq   $0x4, %r8
    0x7fffa103c089 <+1577>: cmpq   %rdx, %r8
    0x7fffa103c08c <+1580>: jne    0x7fffa103c054 ; <+1524>
    0x7fffa103c08e <+1582>: movq   0x583943(%rip), %rax
    0x7fffa103c095 <+1589>: leaq   0x368254(%rip), %rdx
    0x7fffa103c09c <+1596>: movl   $0x2, %esi
    0x7fffa103c0a1 <+1601>: movq   (%rax), %rdi
    0x7fffa103c0a4 <+1604>: xorl   %eax, %eax
    0x7fffa103c0a6 <+1606>: callq  0x7fffa0e74cb0 ; symbol stub for: __fprintf_chk
    0x7fffa103c0ab <+1611>: movq   0x583926(%rip), %rax
    0x7fffa103c0b2 <+1618>: movq   (%rax), %rdi
    0x7fffa103c0b5 <+1621>: jmp    0x7fffa103bd12 ; <+690>
    0x7fffa103c0ba <+1626>: addq   $0x4, %r8
    0x7fffa103c0be <+1630>: leaq   0x154(%rsp), %rax
    0x7fffa103c0c6 <+1638>: cmpq   %rax, %r8
    0x7fffa103c0c9 <+1641>: jne    0x7fffa103c0ba ; <+1626>
    0x7fffa103c0cb <+1643>: jmp    0x7fffa103c08e ; <+1582>
    0x7fffa103c0cd <+1645>: nopl   (%rax)
    0x7fffa103c0d0 <+1648>: movq   0xba0(%rbx), %rcx
    0x7fffa103c0d7 <+1655>: movl   $0x40, %eax
    0x7fffa103c0dc <+1660>: movl   $0x40, %edi
    0x7fffa103c0e1 <+1665>: subq   0xb98(%rbx), %rcx
    0x7fffa103c0e8 <+1672>: sarq   $0x3, %rcx
    0x7fffa103c0ec <+1676>: shll   %cl, %eax
    0x7fffa103c0ee <+1678>: movl   %eax, %edx
    0x7fffa103c0f0 <+1680>: movl   %eax, 0x4c(%rsp)
    0x7fffa103c0f4 <+1684>: leaq   (,%rdx,8), %rax
    0x7fffa103c0fc <+1692>: subq   %rdx, %rax
    0x7fffa103c0ff <+1695>: shlq   $0x4, %rax
    0x7fffa103c103 <+1699>: movq   %rax, %rsi
    0x7fffa103c106 <+1702>: movq   %rax, 0x30(%rsp)
    0x7fffa103c10b <+1707>: callq  0x7fffa1066640 ; Util::memalign_alloc at aligned_alloc.cpp:37:25
    0x7fffa103c110 <+1712>: movq   %rax, 0x28(%rsp)
    0x7fffa103c115 <+1717>: movq   %rax, 0x68(%rsp)
    0x7fffa103c11a <+1722>: testq  %rax, %rax
    0x7fffa103c11d <+1725>: je     0x7fffa103bdee ; <+910>
    0x7fffa103c123 <+1731>: movq   0x30(%rsp), %rcx
    0x7fffa103c128 <+1736>: movl   0x4c(%rsp), %edx
    0x7fffa103c12c <+1740>: movq   %rax, 0x10(%rsp)
    0x7fffa103c131 <+1745>: addq   %rax, %rcx
    0x7fffa103c134 <+1748>: movq   %rcx, 0x30(%rsp)
    0x7fffa103c139 <+1753>: leaq   0xb0(%rsp), %rcx
    0x7fffa103c141 <+1761>: movq   %rcx, 0x40(%rsp)
    0x7fffa103c146 <+1766>: testl  %edx, %edx
    0x7fffa103c148 <+1768>: jne    0x7fffa103c173 ; <+1811>
    0x7fffa103c14a <+1770>: jmp    0x7fffa103c1a8 ; <+1864>
    0x7fffa103c14c <+1772>: nopl   (%rax)
    0x7fffa103c150 <+1776>: movq   %rax, (%rsi)
    0x7fffa103c153 <+1779>: addq   $0x8, %rsi
    0x7fffa103c157 <+1783>: movq   %rsi, 0xb88(%rbx)
    0x7fffa103c15e <+1790>: addq   $0x70, 0x10(%rsp)
    0x7fffa103c164 <+1796>: movq   0x30(%rsp), %rcx
    0x7fffa103c169 <+1801>: movq   0x10(%rsp), %rax
    0x7fffa103c16e <+1806>: cmpq   %rcx, %rax
    0x7fffa103c171 <+1809>: je     0x7fffa103c1a8 ; <+1864>
    0x7fffa103c173 <+1811>: movq   0x10(%rsp), %rax
    0x7fffa103c178 <+1816>: movq   0xb88(%rbx), %rsi
    0x7fffa103c17f <+1823>: movq   %rax, 0xb0(%rsp)
    0x7fffa103c187 <+1831>: cmpq   0xb90(%rbx), %rsi
    0x7fffa103c18e <+1838>: jne    0x7fffa103c150 ; <+1776>
    0x7fffa103c190 <+1840>: movq   0x40(%rsp), %rdx
    0x7fffa103c195 <+1845>: leaq   0xb80(%rbx), %rdi
    0x7fffa103c19c <+1852>: callq  0x7fffa104c4d0 ; std::vector<Vulkan::Buffer*, std::allocator<Vulkan::Buffer*>>::_M_realloc_insert<Vulkan::Buffer*> at vector.tcc:445:7
    0x7fffa103c1a1 <+1857>: jmp    0x7fffa103c15e ; <+1790>
    0x7fffa103c1a3 <+1859>: nopl   (%rax,%rax)
    0x7fffa103c1a8 <+1864>: movq   0xba0(%rbx), %rsi
    0x7fffa103c1af <+1871>: cmpq   0xba8(%rbx), %rsi
    0x7fffa103c1b6 <+1878>: je     0x7fffa103c21f ; <+1983>
    0x7fffa103c1b8 <+1880>: movq   0x28(%rsp), %rax
    0x7fffa103c1bd <+1885>: addq   $0x8, %rsi
    0x7fffa103c1c1 <+1889>: movq   %rax, -0x8(%rsi)
    0x7fffa103c1c5 <+1893>: movq   %rsi, 0xba0(%rbx)
    0x7fffa103c1cc <+1900>: movq   0xb88(%rbx), %rax
    0x7fffa103c1d3 <+1907>: jmp    0x7fffa103bdc0 ; <+864>
    0x7fffa103c1d8 <+1912>: cmpq   $0x0, 0x28(%rsp)
    0x7fffa103c1de <+1918>: movq   $0x0, (%r12)
    0x7fffa103c1e6 <+1926>: je     0x7fffa103baef ; <+143>
    0x7fffa103c1ec <+1932>: movq   0x28(%rsp), %rax
    0x7fffa103c1f1 <+1937>: lock
    0x7fffa103c1f2 <+1938>: subq   $0x1, (%rax)
    0x7fffa103c1f6 <+1942>: jne    0x7fffa103baef ; <+143>
    0x7fffa103c1fc <+1948>: movq   0x28(%rsp), %rsi
    0x7fffa103c201 <+1953>: leaq   0xb0(%rsp), %rdi
    0x7fffa103c209 <+1961>: callq  0x7fffa100d770 ; Vulkan::BufferDeleter::operator()(Vulkan::Buffer*)
    0x7fffa103c20e <+1966>: jmp    0x7fffa103baef ; <+143>
    0x7fffa103c213 <+1971>: xorl   %esi, %esi
    0x7fffa103c215 <+1973>: callq  0x7fffa0e74430 ; symbol stub for: memset
    0x7fffa103c21a <+1978>: jmp    0x7fffa103bfcc ; <+1388>
    0x7fffa103c21f <+1983>: leaq   0x68(%rsp), %rdx
    0x7fffa103c224 <+1988>: leaq   0xb98(%rbx), %rdi
    0x7fffa103c22b <+1995>: callq  0x7fffa1049160 ; std::vector<std::unique_ptr<Vulkan::Buffer, Util::ObjectPool<Vulkan::Buffer>::MallocDeleter>, std::allocator<std::unique_ptr<Vulkan::Buffer, Util::ObjectPool<Vulkan::Buffer>::MallocDeleter>>>::_M_realloc_insert<Vulkan::Buffer*&> at vector.tcc:445:7
    0x7fffa103c230 <+2000>: jmp    0x7fffa103c1cc ; <+1900>
    0x7fffa103c232 <+2002>: callq  0x7fffa10665d0 ; Vulkan::get_current_thread_index at thread_id.cpp:31:1
    0x7fffa103c237 <+2007>: leaq   0x14b0(%rbx), %r13
    0x7fffa103c23e <+2014>: movl   %eax, %ebp
    0x7fffa103c240 <+2016>: movq   %r13, %rdi
    0x7fffa103c243 <+2019>: callq  0x7fffa0e74b30 ; symbol stub for: pthread_mutex_lock
    0x7fffa103c248 <+2024>: movl   %eax, %edi
    0x7fffa103c24a <+2026>: testl  %eax, %eax
    0x7fffa103c24c <+2028>: jne    0x7fffa103c329 ; <+2249>
    0x7fffa103c252 <+2034>: leaq   0xb0(%rsp), %rax
    0x7fffa103c25a <+2042>: xorl   %r8d, %r8d
    0x7fffa103c25d <+2045>: movl   %ebp, %edx
    0x7fffa103c25f <+2047>: movq   %rbx, %rsi
    0x7fffa103c262 <+2050>: movl   $0x2, %ecx
    0x7fffa103c267 <+2055>: movq   %rax, %rdi
    0x7fffa103c26a <+2058>: movq   %rax, 0x8(%rsp)
    0x7fffa103c26f <+2063>: callq  0x7fffa102d460 ; Vulkan::Device::request_command_buffer_nolock(unsigned int, Vulkan::CommandBuffer::Type, bool) (.localalias)
    0x7fffa103c274 <+2068>: movq   0xb0(%rsp), %rbp
    0x7fffa103c27c <+2076>: movq   %r13, %rdi
    0x7fffa103c27f <+2079>: callq  0x7fffa0e745b0 ; symbol stub for: pthread_mutex_unlock
    0x7fffa103c284 <+2084>: xorl   %edx, %edx
    0x7fffa103c286 <+2086>: leaq   0x341adc(%rip), %rsi
    0x7fffa103c28d <+2093>: movq   %rbp, %rdi
    0x7fffa103c290 <+2096>: movq   %rbp, 0x60(%rsp)
    0x7fffa103c295 <+2101>: callq  0x7fffa101bdc0 ; Vulkan::CommandBuffer::begin_region at command_buffer.cpp:2377:1
    0x7fffa103c29a <+2106>: movq   0x28(%rsp), %rsi
    0x7fffa103c29f <+2111>: xorl   %edx, %edx
    0x7fffa103c2a1 <+2113>: movq   %rbp, %rdi
    0x7fffa103c2a4 <+2116>: callq  0x7fffa100e740 ; Vulkan::CommandBuffer::fill_buffer [inlined] Vulkan::CommandBuffer::fill_buffer(Vulkan::Buffer const&, unsigned int, unsigned long, unsigned long) at command_buffer.cpp:69:8
    0x7fffa103c2a9 <+2121>: movq   %rbp, %rdi
    0x7fffa103c2ac <+2124>: callq  0x7fffa101bec0 ; Vulkan::CommandBuffer::end_region at command_buffer.cpp:2417:6
    0x7fffa103c2b1 <+2129>: jmp    0x7fffa103bf12 ; <+1202>
    0x7fffa103c2b6 <+2134>: movq   0x8(%rsp), %rdi
    0x7fffa103c2bb <+2139>: movq   %rbp, %rsi
    0x7fffa103c2be <+2142>: callq  0x7fffa101c670 ; Vulkan::CommandBufferDeleter::operator()(Vulkan::CommandBuffer*)
    0x7fffa103c2c3 <+2147>: jmp    0x7fffa103bf58 ; <+1272>
    0x7fffa103c2c8 <+2152>: movq   %r14, %rsi
    0x7fffa103c2cb <+2155>: movq   %r15, %rdi
    0x7fffa103c2ce <+2158>: callq  0x7fffa100d770 ; Vulkan::BufferDeleter::operator()(Vulkan::Buffer*)
    0x7fffa103c2d3 <+2163>: jmp    0x7fffa103bf0d ; <+1197>
    0x7fffa103c2d8 <+2168>: callq  0x7fffa0e74920 ; symbol stub for: __stack_chk_fail
    0x7fffa103c2dd <+2173>: movq   0x158(%rsp), %rdx
    0x7fffa103c2e5 <+2181>: subq   %fs:0x28, %rdx
    0x7fffa103c2ee <+2190>: jne    0x7fffa103c2d8 ; <+2168>
    0x7fffa103c2f0 <+2192>: movl   %eax, %edi
    0x7fffa103c2f2 <+2194>: callq  0x7fffa0e86900 ; std::__throw_system_error(int)
    0x7fffa103c2f7 <+2199>: movq   0x158(%rsp), %rax
    0x7fffa103c2ff <+2207>: subq   %fs:0x28, %rax
    0x7fffa103c308 <+2216>: jne    0x7fffa103c2d8 ; <+2168>
    0x7fffa103c30a <+2218>: callq  0x7fffa0e86900 ; std::__throw_system_error(int)
    0x7fffa103c30f <+2223>: movq   0x158(%rsp), %rdx
    0x7fffa103c317 <+2231>: subq   %fs:0x28, %rdx
    0x7fffa103c320 <+2240>: jne    0x7fffa103c2d8 ; <+2168>
    0x7fffa103c322 <+2242>: movl   %eax, %edi
    0x7fffa103c324 <+2244>: callq  0x7fffa0e86900 ; std::__throw_system_error(int)
    0x7fffa103c329 <+2249>: movq   0x158(%rsp), %rax
    0x7fffa103c331 <+2257>: subq   %fs:0x28, %rax
    0x7fffa103c33a <+2266>: jne    0x7fffa103c2d8 ; <+2168>
    0x7fffa103c33c <+2268>: callq  0x7fffa0e86900 ; std::__throw_system_error(int)
    0x7fffa103c341 <+2273>: movq   %rax, %rbx
    0x7fffa103c344 <+2276>: jmp    0x7fffa0e7a680 ; Vulkan::Device::create_buffer(Vulkan::BufferCreateInfo const&, void const*) (.cold)
    0x7fffa103c349 <+2281>: movq   %rax, %rbx
    0x7fffa103c34c <+2284>: jmp    0x7fffa0e7a6cc ; Vulkan::Device::create_buffer(Vulkan::BufferCreateInfo const&, void const*) (.cold) + 76
    0x7fffa103c351 <+2289>: movq   %rax, %rbx
    0x7fffa103c354 <+2292>: jmp    0x7fffa0e7a680 ; Vulkan::Device::create_buffer(Vulkan::BufferCreateInfo const&, void const*) (.cold)
    0x7fffa103c359 <+2297>: movq   %rax, %rbx
    0x7fffa103c35c <+2300>: jmp    0x7fffa0e7a6db ; Vulkan::Device::create_buffer(Vulkan::BufferCreateInfo const&, void const*) (.cold) + 91
    0x7fffa103c361 <+2305>: movq   %rax, %rbx
    0x7fffa103c364 <+2308>: jmp    0x7fffa0e7a6c4 ; Vulkan::Device::create_buffer(Vulkan::BufferCreateInfo const&, void const*) (.cold) + 68
    0x7fffa103c369 <+2313>: movq   %rax, %rbx
    0x7fffa103c36c <+2316>: jmp    0x7fffa0e7a697 ; Vulkan::Device::create_buffer(Vulkan::BufferCreateInfo const&, void const*) (.cold) + 23
    0x7fffa103c371 <+2321>: movq   %rax, %rbx
    0x7fffa103c374 <+2324>: jmp    0x7fffa0e7a688 ; Vulkan::Device::create_buffer(Vulkan::BufferCreateInfo const&, void const*) (.cold) + 8
```
