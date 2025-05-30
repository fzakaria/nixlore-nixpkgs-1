From: "raj-magesh" <raj-magesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tabby: `llama-server` dumps core; support empty `services.tabby.model`
Date: Fri, 30 May 2025 00:46:59 +0000
Message-ID: <412210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412210
X-GitHub-Login: raj-magesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I use `tabby` solely with local models run with Ollama. This means that I don't need to specify `services.tabby.model` and the line

`ExecStart = "${lib.getExe tabbyPackage} serve --model ${cfg.model} --host ${cfg.host} --port ${toString cfg.port} --device ${tabbyPackage.featureDevice}";`

can be replaced with `ExecStart = "${lib.getExe tabbyPackage} serve --host ${cfg.host} --port ${toString cfg.port} --device ${tabbyPackage.featureDevice}";`.

Normally, I'd be fine with leaving a placeholder model there, but for some reason `tabby` keeps failing because `llama-server` coredumps, and omitting the model fixes it and allows me to keep using `tabby` with `ollama`.

Would it be possible to allow `services.tabby.model` to be blank?

### Steps to reproduce

Run `tabby` with `services.tabby.enable = true`.

My GPU is an AMD RX 7900 XTX, which might be causing issues with `llama-server`, but `ollama` runs perfectly.

### Expected behaviour

`tabby` should work without `llama-server` dumping core. An empty `services.tabby.model`  should be supported.

### Screenshots

_No response_

### Relevant log output

```console
May 29 18:25:40 desktop systemd-coredump[3632]: [🡕] Process 3630 (llama-server) of user 61202 dumped core.

                                                Module /nix/store/6n37azrm6lqzajhf96j13cwfc212ikcw-llama-cpp-5416/bin/llama-server without build-id.
                                                Module libbz2.so.1 without build-id.
                                                Module liblzma.so.5 without build-id.
                                                Module libxml2.so.2 without build-id.
                                                Module libffi.so.8 without build-id.
                                                Module libXdmcp.so.6 without build-id.
                                                Module libXau.so.6 without build-id.
                                                Module libatomic.so.1 without build-id.
                                                Module libdrm_amdgpu.so.1 without build-id.
                                                Module libdrm.so.2 without build-id.
                                                Module libXext.so.6 without build-id.
                                                Module libGLdispatch.so.0 without build-id.
                                                Module libxcb.so.1 without build-id.
                                                Module libnuma.so.1 without build-id.
                                                Module libhsa-runtime64.so.1 without build-id.
                                                Module libamd_comgr.so.2 without build-id.
                                                Module libGLX.so.0 without build-id.
                                                Module libOpenGL.so.0 without build-id.
                                                Module libX11.so.6 without build-id.
                                                Module libhipblaslt.so.0 without build-id.
                                                Module librocsolver.so.0 without build-id.
                                                Module libbrotlicommon.so.1 without build-id.
                                                Module libkeyutils.so.1 without build-id.
                                                Module libkrb5support.so.0 without build-id.
                                                Module libcom_err.so.3 without build-id.
                                                Module libk5crypto.so.3 without build-id.
                                                Module libkrb5.so.3 without build-id.
                                                Module libunistring.so.5 without build-id.
                                                Module libamdhip64.so.6 without build-id.
                                                Module librocblas.so.4 without build-id.
                                                Module libhipblas.so.2 without build-id.
                                                Module libgomp.so.1 without build-id.
                                                Module libz.so.1 without build-id.
                                                Module librocblas.so.4 without build-id.
                                                Module libhipblas.so.2 without build-id.
                                                Module libgomp.so.1 without build-id.
                                                Module libz.so.1 without build-id.
                                                Module libbrotlidec.so.1 without build-id.
                                                Module libzstd.so.1 without build-id.
                                                Module libgssapi_krb5.so.2 without build-id.
                                                Module libpsl.so.5 without build-id.
                                                Module libssh2.so.1 without build-id.
                                                Module libidn2.so.0 without build-id.
                                                Module libnghttp2.so.14 without build-id.
                                                Module libgcc_s.so.1 without build-id.
                                                Module libstdc++.so.6 without build-id.
                                                Module libggml-base.so without build-id.
                                                Module libggml-hip.so without build-id.
                                                Module libggml-cpu.so without build-id.
                                                Module libggml.so without build-id.
                                                Module libllama.so without build-id.
                                                Stack trace of thread 3630:
                                                #0  0x00007f80a2899cdc __pthread_kill_implementation (libc.so.6 + 0x99cdc)
                                                #1  0x00007f80a28413c6 raise (libc.so.6 + 0x413c6)
                                                #2  0x00007f80a282893a abort (libc.so.6 + 0x2893a)
                                                #3  0x00007f8090ed6a13 _ZN4rocr4core7Runtime10FreeMemoryEPv (libhsa-runtime64.so.1 + 0xd6a13)
                                                #4  0x00007f8090ebb2cb _ZN4rocr3HSA15hsa_memory_freeEPv (libhsa-runtime64.so.1 + 0xbb2cb)
                                                #5  0x00007f809ceb630f n/a (libamdhip64.so.6 + 0x4b630f)
                                                #6  0x00007f809ceef1aa n/a (libamdhip64.so.6 + 0x4ef1aa)
                                                #7  0x00007f809ceef629 n/a (libamdhip64.so.6 + 0x4ef629)
                                                #8  0x00007f809ce7686d n/a (libamdhip64.so.6 + 0x47686d)
                                                #9  0x00007f809ce9f97b n/a (libamdhip64.so.6 + 0x49f97b)
                                                #10 0x00007f809cd5e885 n/a (libamdhip64.so.6 + 0x35e885)
                                                #11 0x00007f809cb7a414 n/a (libamdhip64.so.6 + 0x17a414)
                                                #12 0x00007f80a284385f __call_tls_dtors (libc.so.6 + 0x4385f)
                                                #13 0x00007f80a2843c5a __run_exit_handlers (libc.so.6 + 0x43c5a)
                                                #14 0x00007f80a2843cb0 exit (libc.so.6 + 0x43cb0)
                                                #15 0x00007f80a2f3e416 ggml_abort (libggml-base.so + 0x14416)
                                                #16 0x00007f80a30d4722 _Z15ggml_cuda_errorPKcS0_S0_iS0_ (libggml-hip.so + 0xd4722)
                                                #17 0x00007f80a30dac31 _ZL31ggml_backend_cuda_graph_computeP12ggml_backendP11ggml_cgraph (libggml-hip.so + 0xdac31)
                                                #18 0x00007f80a2f550c4 ggml_backend_sched_graph_compute_async (libggml-base.so + 0x2b0c4)
                                                #19 0x00007f80a674a321 _ZN13llama_context13graph_computeEP11ggml_cgraphb (libllama.so + 0x75321)
                                                #20 0x00007f80a674f82e _ZN13llama_context6decodeER11llama_batch (libllama.so + 0x7a82e)
                                                #21 0x00007f80a6750dfb llama_decode (libllama.so + 0x7bdfb)
                                                #22 0x00000000005fe454 _Z23common_init_from_paramsR13common_params (/nix/store/6n37azrm6lqzajhf96j13cwfc212ikcw-llama-cpp-5416/bin/lla>
                                                #23 0x00000000004e9224 _ZN14server_context10load_modelERK13common_params (/nix/store/6n37azrm6lqzajhf96j13cwfc212ikcw-llama-cpp-5416/b>
                                                #24 0x0000000000446ffa main (/nix/store/6n37azrm6lqzajhf96j13cwfc212ikcw-llama-cpp-5416/bin/llama-server + 0x46ffa)
                                                #25 0x00007f80a282a47e __libc_start_call_main (libc.so.6 + 0x2a47e)
                                                #26 0x00007f80a282a539 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a539)
                                                #27 0x0000000000448ed5 _start (/nix/store/6n37azrm6lqzajhf96j13cwfc212ikcw-llama-cpp-5416/bin/llama-server + 0x48ed5)
                                                ELF object binary architecture: AMD x86-64
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.0, NixOS, 25.11 (Xantusia), 25.11.20250527.4faa5f5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/raj/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/raj/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/raj/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/raj/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/mwj0n047v7pzwd2c466ibb4mmqay883f-lix-2.93.0/share`
 - nixpkgs: `/nix/store/7z0c39jdpwfp86vbibi8q2l0pa22y77s-source`

### Notify maintainers

@ghthor 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412210
