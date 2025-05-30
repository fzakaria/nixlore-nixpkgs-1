From: "Industrial" <Industrial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser: SIGSEGV
Date: Fri, 30 May 2025 08:18:10 +0000
Message-ID: <412280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412280
X-GitHub-Login: Industrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Crashes a few seconds after launch.

### Steps to reproduce
```
❯ qutebrowser
10:12:27 INFO: Run :adblock-update to get adblock lists.
Received signal 11 SEGV_MAPERR 000000000000
#0 0x7fb6bd052f05 base::debug::CollectStackTrace()
#1 0x7fb6bd036546 base::debug::StackTrace::StackTrace()
#2 0x7fb6bd0536f9 base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x7fb6ce041470 (/nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6+0x4146f)
#4 0x7fb6b8c71074 gfx::GpuFenceHandle::Clone()
#5 0x7fb6bf4369eb gpu::GLTexturePassthroughOzoneImageRepresentation::EndAccess()
#6 0x7fb6bf435186 gpu::SkiaGLImageRepresentation::EndWriteAccess()
#7 0x7fb6bf2d61d9 gpu::SkiaImageRepresentation::ScopedWriteAccess::~ScopedWriteAccess()
#8 0x7fb6bf2d6451 gpu::SkiaGaneshImageRepresentation::ScopedGaneshWriteAccess::~ScopedGaneshWriteAccess()
#9 0x7fb6b80db52c QtWebEngineCore::NativeSkiaOutputDevice::Buffer::endWriteSkia()
#10 0x7fb6bf7c9372 viz::SkiaOutputDevice::ScopedPaint::~ScopedPaint()
#11 0x7fb6bf76d7a9 viz::SkiaOutputSurfaceImplOnGpu::PostSubmit()
#12 0x7fb6bf75f8c1 base::internal::Invoker<>::RunOnce()
#13 0x7fb6bf7c79e5 viz::SkiaOutputDevice::Submit()
#14 0x7fb6bf763acf viz::SkiaOutputSurfaceImplOnGpu::SwapBuffersInternal()
#15 0x7fb6bf767dfc viz::SkiaOutputSurfaceImplOnGpu::SwapBuffers()
#16 0x7fb6bf84c249 base::internal::Invoker<>::RunOnce()
#17 0x7fb6bf84d1e9 base::internal::Invoker<>::RunOnce()
#18 0x7fb6bea6bd94 gpu::Scheduler::ExecuteSequence()
#19 0x7fb6bea6c778 gpu::Scheduler::RunNextTask()
#20 0x7fb6bcfc0425 base::TaskAnnotator::RunTaskImpl()
#21 0x7fb6bcfe9800 base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::DoWorkImpl()
#22 0x7fb6bcfea9af base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::DoWork()
#23 0x7fb6bcf5e90c base::MessagePumpDefault::Run()
#24 0x7fb6bcfe8a5a base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::Run()
#25 0x7fb6bcf99bc9 base::RunLoop::Run()
#26 0x7fb6bd010b9c base::Thread::ThreadMain()
#27 0x7fb6bd02fa69 base::(anonymous namespace)::ThreadFunc()
#28 0x7fb6ce097e63 start_thread
#29 0x7fb6ce11bdbc __clone3
  r8: 0000000000000000  r9: 0000000000000000 r10: 0000000000000000 r11: 0000000000000000
 r12: 00007fb62e7fa838 r13: 00007fb62e7fa820 r14: 00007fb6b80a5330 r15: 00007fb60479b510
  di: 00007fb62e7fa838  si: 0000000000000000  bp: 00007fb62e7fa810  bx: 00007fb62e7fa838
  dx: 0000000000000000  ax: 0000000000000000  cx: 0000000000000000  sp: 00007fb62e7fa7a0
  ip: 00007fb6b8c71074 efl: 0000000000010206 cgf: 002b000000000033 erf: 0000000000000004
 trp: 000000000000000e msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
fish: Job 1, 'qutebrowser' terminated by signal SIGSEGV (Address boundary error)
⏎
~ took 14s
```
### Expected behaviour

Normal start

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.11 (Xantusia), 25.11.20250529.3866ad9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/s7ga48spdagfm0j1rd740q52ih159g51-source`

### Notify maintainers

@jagajaga
@rnhmjoj
@ebzzry
@dotlambda

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412280
