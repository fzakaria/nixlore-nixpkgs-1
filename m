From: "Doosty" <Doosty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bindfs: incompatibility with fuse3 results in many different packages crash with SIGBUS
Date: Fri, 27 Jun 2025 22:52:38 +0000
Message-ID: <420513.c3014570753@nixpkgs.nixlore.dev>
In-Reply-To: <420513@nixpkgs.nixlore.dev>
References: <420513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420513#issuecomment-3014570753
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In recent days im having issues with programs crashing with the same error. Im pretty sure its because of [impermanence](https://github.com/nix-community/impermanence)'s bindfs mount somehow.

When storing `~/.config/chromium` with impermanence home-manager module (fixed when disabling the mount and regenerating chromium profile)
```sh
❯ chromium
# ....
[0628/001305.318093:ERROR:third_party/crashpad/crashpad/snapshot/elf/elf_dynamic_array_reader.h:64] tag not found
[0628/001305.318150:ERROR:third_party/crashpad/crashpad/snapshot/elf/elf_dynamic_array_reader.h:64] tag not found
[0628/001305.318217:ERROR:third_party/crashpad/crashpad/snapshot/elf/elf_dynamic_array_reader.h:64] tag not found
[0628/001305.318224:ERROR:third_party/crashpad/crashpad/util/process/process_memory_range.cc:75] read out of range
[1]    491011 bus error (core dumped)  chromium
```
When accesing a git repo inside a directory stored with impermanence
```sh
❯ git push
[1]    56850 bus error (core dumped)  git push

# also starship prompt completely crashing when entering the dir (in logs git plugin bus error is the cause)
```
Stack trace from latest chromium crash, as per @dramforever instructions
```
❯ coredumpctl
TIME                           PID  UID GID SIG     COREFILE EXE                                                                                                                SIZE
Sat 2025-06-28 00:01:59 CEST  2143 1001 100 SIGBUS  present  /nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium 26.8M
Sat 2025-06-28 00:05:32 CEST  4212 1001 100 SIGBUS  present  /nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium 18.8M
Sat 2025-06-28 00:08:51 CEST  4643 1001 100 SIGBUS  present  /nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium 23.4M
Sat 2025-06-28 00:09:43 CEST  5051 1001 100 SIGBUS  present  /nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium 20.6M
Sat 2025-06-28 00:10:17 CEST  5374 1001 100 SIGSEGV present  /nix/store/hjqxcj1fflshwpl0gxp3nc0zkf9dy47p-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium           13.3M
Sat 2025-06-28 00:10:53 CEST  5681 1001 100 SIGSEGV present  /nix/store/hjqxcj1fflshwpl0gxp3nc0zkf9dy47p-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium           13.3M
Sat 2025-06-28 00:16:22 CEST  8693 1001 100 SIGBUS  present  /nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium 15.6M
Sat 2025-06-28 00:16:43 CEST  8968 1001 100 SIGBUS  present  /nix/store/hjqxcj1fflshwpl0gxp3nc0zkf9dy47p-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium           13.2M
Sat 2025-06-28 00:29:32 CEST 13919 1001 100 SIGBUS  present  /nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium 15.7M

❯ coredumpctl debug 13919 -A "-ex backtrace -ex quit"
           PID: 13919 (chromium)
           UID: 1001 (tvbox)
           GID: 100 (users)
        Signal: 7 (BUS)
     Timestamp: Sat 2025-06-28 00:29:19 CEST (29min ago)
  Command Line: $'/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium --app=https://eon.tv/login --load-extension=/nix/store/0sk39gbgwnzrj1k18w557p750zp7w0d6-my-local-extension-1.0.0 --user-data-dir=/home/tvbox/chromium-eon-profile'
    Executable: /nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium
 Control Group: /user.slice/user-1001.slice/user@1001.service/app.slice/app-org.chromium.Chromium-13919.scope
          Unit: user@1001.service
     User Unit: app-org.chromium.Chromium-13919.scope
         Slice: user-1001.slice
     Owner UID: 1001 (tvbox)
       Boot ID: febfbc5a266842088fcfc0cf4b1e081f
    Machine ID: 117bf1c1c7b8479e9b0bb8c6564031cb
      Hostname: vmlocal-tvbox-nixos
       Storage: /var/lib/systemd/coredump/core.chromium.1001.febfbc5a266842088fcfc0cf4b1e081f.13919.1751063359000000.zst (present)
  Size on Disk: 15.7M
       Message: Process 13919 (chromium) of user 1001 dumped core.

                Module libnssckbi.so without build-id.
                Module libfreeblpriv3.so without build-id.
                Module libsoftokn3.so without build-id.
                Module libdconfsettings.so without build-id.
                Module libpciaccess.so.0 without build-id.
                Module liblzma.so.5 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libsensors.so.5 without build-id.
                Module libzstd.so.1 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libXxf86vm.so.1 without build-id.
                Module libxcb-glx.so.0 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libGL.so.1 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libtinysparql-3.0.so.0 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libgmp.so.10 without build-id.
                Module libnettle.so.8 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libunistring.so.5 without build-id.
                Module libidn2.so.0 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libssp.so.0 without build-id.
                Module libxml2.so.16 without build-id.
                Module libogg.so.0 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libcap.so.2 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libthai.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libdrm.so.2 without build-id.
                Module libXrender.so.1 without build-id.
                Module libXi.so.6 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libavahi-client.so.3 without build-id.
                Module libavahi-common.so.3 without build-id.
                Module libselinux.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libplc4.so without build-id.
                Module libplds4.so without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libxslt.so.1 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libpulse.so.0 without build-id.
                Module libasound.so.2 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libgbm.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXext.so.6 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libX11.so.6 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libpng16.so.16 without build-id.
                Module libexpat.so.1 without build-id.
                Module libcups.so.2 without build-id.
                Module libnspr4.so without build-id.
                Module libnssutil3.so without build-id.
                Module libnss3.so without build-id.
                Module libsmime3.so without build-id.
                Stack trace of thread 13961:
                #0  0x000056130351a390 _ZN4base16HistogramSamples22AccumulateSingleSampleEiim (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x90e9390)
                #1  0x0000561303523996 _ZN4base16SampleVectorBase10AccumulateEii (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x90f2996)
                #2  0x00005613035144f2 _ZN4base9Histogram3AddEi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x90e34f2)
                #3  0x0000561300ee1d85 _ZN7storage21ServiceWorkerDatabase29GetRegistrationsForStorageKeyERKN5blink10StorageKeyEPNSt4__Cr6vectorIN4mojo9StructPtrINS_5mojom29ServiceWorkerRegistrationDataEEENS5_9allocatorISB_EEEEPNS6_INS6_INS8_INS9_27ServiceWorkerResourceRecordEEENSC_ISH_EEEENSC_ISJ_EEEE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x6ab0d85)
                #4  0x0000561300efd376 _ZN7storage20ServiceWorkerStorage24FindRegistrationForScopeERK4GURLRKN5blink10StorageKeyEN4base12OnceCallbackIFvN4mojo9StructPtrINS_5mojom29ServiceWorkerRegistrationDataEEENSt4__Cr10unique_ptrINSF_6vectorINSB_INSC_27ServiceWorkerResourceRecordEEENSF_9allocatorISJ_EEEENSF_14default_deleteISM_EEEENSC_27ServiceWorkerDatabaseStatusEEEE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x6acc376)
                #5  0x00005612feb49ec3 _ZN7storage5mojom39ServiceWorkerStorageControlStubDispatch19AcceptWithResponderEPNS0_27ServiceWorkerStorageControlEPN4mojo7MessageENSt4__Cr10unique_ptrINS4_25MessageReceiverWithStatusENS7_14default_deleteIS9_EEEE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x4718ec3)
                #6  0x00005613034ca62e _ZN4mojo23InterfaceEndpointClient26HandleIncomingMessageThunk6AcceptEPNS_7MessageE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x909962e)
                #7  0x00005613034d28ca _ZN4mojo17MessageDispatcher6AcceptEPNS_7MessageE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x90a18ca)
                #8  0x00005613034cc89d _ZN4mojo23InterfaceEndpointClient21HandleIncomingMessageEPNS_7MessageE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x909b89d)
                #9  0x00005613034d70e3 _ZN4mojo8internal15MultiplexRouter22ProcessIncomingMessageEPNS1_14MessageWrapperENS1_18ClientCallBehaviorEPN4base19SequencedTaskRunnerE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x90a60e3)
                #10 0x00005613034d679f _ZN4mojo8internal15MultiplexRouter6AcceptEPNS_7MessageE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x90a579f)
                #11 0x00005613034d28ca _ZN4mojo17MessageDispatcher6AcceptEPNS_7MessageE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x90a18ca)
                #12 0x00005613034c8082 _ZN4mojo9Connector15DispatchMessageENS_16ScopedHandleBaseINS_13MessageHandleEEE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9097082)
                #13 0x00005613034c877e _ZN4mojo9Connector24ReadAllAvailableMessagesEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x909777e)
                #14 0x00005613034c8545 _ZN4mojo9Connector20OnWatcherHandleReadyEPKcj (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9097545)
                #15 0x00005612feae1d35 _ZN4mojo13SimpleWatcher17DiscardReadyStateERKN4base17RepeatingCallbackIFvjEEEjRKNS_18HandleSignalsStateE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x46b0d35)
                #16 0x00005613039a42f5 _ZN4mojo13SimpleWatcher13OnHandleReadyEijRKNS_18HandleSignalsStateE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x95732f5)
                #17 0x0000561303569b2e _ZN4base13TaskAnnotator11RunTaskImplERNS_11PendingTaskE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9138b2e)
                #18 0x0000561303599139 _ZN4base8internal11TaskTracker16RunBlockShutdownERNS0_4TaskERKNS_10TaskTraitsEPNS0_10TaskSourceERKNS0_13SequenceTokenE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9168139)
                #19 0x0000561303598b67 _ZN4base8internal11TaskTracker7RunTaskENS0_4TaskEPNS0_10TaskSourceERKNS_10TaskTraitsE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9167b67)
                #20 0x0000561303598503 _ZN4base8internal11TaskTracker17RunAndPopNextTaskENS0_20RegisteredTaskSourceE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9167503)
                #21 0x00005613035aded2 _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917ced2)
                #22 0x00005613035ad9fd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c9fd)
                #23 0x00005613035ad89c _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c89c)
                #24 0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #25 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #26 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13935:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe9a302 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a302)
                #2  0x00005613035cc9d9 _ZN4base17ConditionVariable9TimedWaitERKNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919b9d9)
                #3  0x0000561303603b78 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91d2b78)
                #4  0x0000561303565ee8 _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9134ee8)
                #5  0x00005613035af8fd _ZN4base11HangWatcher3RunEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917e8fd)
                #6  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #7  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #8  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13919:
                #0  0x00007f98eff14d90 ppoll (libc.so.6 + 0x114d90)
                #1  0x00007f98f10233a8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x653a8)
                #2  0x00007f98f1023b4f g_main_context_iteration (libglib-2.0.so.0 + 0x65b4f)
                #3  0x0000561303607bd6 _ZN4base15MessagePumpGlib3RunEPNS_11MessagePump8DelegateE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91d6bd6)
                #4  0x000056130358f98e _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x915e98e)
                #5  0x0000561303545dc5 _ZN4base7RunLoop3RunERKNS_8LocationE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9114dc5)
                #6  0x00005613003eeb2b _ZN7content15BrowserMainLoop18RunMainMessageLoopEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x5fbdb2b)
                #7  0x00005613003f0a32 _ZN7content21BrowserMainRunnerImpl3RunEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x5fbfa32)
                #8  0x00005613003eac78 _ZN7content11BrowserMainENS_18MainFunctionParamsE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x5fb9c78)
                #9  0x00005613024d20f8 _ZN7content21ContentMainRunnerImpl3RunEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x80a10f8)
                #10 0x00005613024cecc4 _ZN7content11ContentMainENS_17ContentMainParamsE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x809dcc4)
                #11 0x00005612fd364190 ChromeMain (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x2f33190)
                #12 0x00007f98efe2a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                #13 0x00007f98efe2a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                #14 0x00005612fcda3025 _start (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x2972025)

                Stack trace of thread 13928:
                #0  0x00007f98eff147bd __poll (libc.so.6 + 0x1147bd)
                #1  0x0000561300d76b07 _ZN7content17SandboxIPCHandler3RunEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x6945b07)
                #2  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #3  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #4  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13962:
                #0  0x00007f98eff144a5 __open (libc.so.6 + 0x1144a5)
                #1  0x00007f98f0407720 chase (libudev.so.1 + 0x24720)
                #2  0x00007f98f03f8a84 device_set_syspath (libudev.so.1 + 0x15a84)
                #3  0x00007f98f03f9285 sd_device_new_from_syspath (libudev.so.1 + 0x16285)
                #4  0x00007f98f03f9d17 sd_device_get_parent (libudev.so.1 + 0x16d17)
                #5  0x00007f98f03f3578 enumerator_scan_dir_and_add_devices (libudev.so.1 + 0x10578)
                #6  0x00007f98f03f3994 enumerator_scan_dir (libudev.so.1 + 0x10994)
                #7  0x00007f98f03f3a87 enumerator_scan_devices_all (libudev.so.1 + 0x10a87)
                #8  0x00007f98f03f3e75 device_enumerator_scan_devices (libudev.so.1 + 0x10e75)
                #9  0x0000561304f6a1d7 _ZN6device11UdevWatcher24EnumerateExistingDevicesEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0xab391d7)
                #10 0x000056130650abe3 _ZN4base23sequence_bound_internal7StorageIN6device15UsbServiceLinux24BlockingTaskRunnerHelperENS0_17CrossThreadTraitsEE17InternalConstructIJNS_7WeakPtrIS3_EERK13scoped_refptrINS_19SequencedTaskRunnerEEEEEvPS4_DpOu7__decayIT_E (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0xc0d9be3)
                #11 0x0000561303569b2e _ZN4base13TaskAnnotator11RunTaskImplERNS_11PendingTaskE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9138b2e)
                #12 0x0000561303598f19 _ZN4base8internal11TaskTracker21RunContinueOnShutdownERNS0_4TaskERKNS_10TaskTraitsEPNS0_10TaskSourceERKNS0_13SequenceTokenE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9167f19)
                #13 0x0000561303598b16 _ZN4base8internal11TaskTracker7RunTaskENS0_4TaskEPNS0_10TaskSourceERKNS_10TaskTraitsE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9167b16)
                #14 0x0000561303598503 _ZN4base8internal11TaskTracker17RunAndPopNextTaskENS0_20RegisteredTaskSourceE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9167503)
                #15 0x00005613035aded2 _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917ced2)
                #16 0x00005613035ad9fd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c9fd)
                #17 0x00005613035ad89c _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c89c)
                #18 0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #19 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #20 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13939:
                #0  0x00007f98eff0faeb access (libc.so.6 + 0x10faeb)
                #1  0x00005613035e575a _ZN4base10PathExistsERKNS_8FilePathE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91b475a)
                #2  0x00005613035dde89 _ZN25JSONFileValueDeserializer11DeserializeEPiPNSt4__Cr12basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91ace89)
                #3  0x00005613044e133b _ZN12_GLOBAL__N_117ReadPrefsFromDiskERKN4base8FilePathE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0xa0b033b)
                #4  0x00005613060e35e2 _ZN4base23sequence_bound_internal7StorageIN13update_client12CrxCacheImplENS0_17CrossThreadTraitsEE17InternalConstructIJRNS_8FilePathEEEEvPS3_DpOu7__decayIT_E (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0xbcb25e2)
                #5  0x0000561303569b2e _ZN4base13TaskAnnotator11RunTaskImplERNS_11PendingTaskE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9138b2e)
                #6  0x0000561303599029 _ZN4base8internal11TaskTracker17RunSkipOnShutdownERNS0_4TaskERKNS_10TaskTraitsEPNS0_10TaskSourceERKNS0_13SequenceTokenE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9168029)
                #7  0x0000561303598b38 _ZN4base8internal11TaskTracker7RunTaskENS0_4TaskEPNS0_10TaskSourceERKNS_10TaskTraitsE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9167b38)
                #8  0x0000561303598503 _ZN4base8internal11TaskTracker17RunAndPopNextTaskENS0_20RegisteredTaskSourceE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9167503)
                #9  0x00005613035aded2 _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917ced2)
                #10 0x00005613035ad9fd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c9fd)
                #11 0x00005613035ad89c _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c89c)
                #12 0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #13 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #14 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13963:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe9a302 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a302)
                #2  0x00005613035cc9d9 _ZN4base17ConditionVariable9TimedWaitERKNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919b9d9)
                #3  0x0000561303603b78 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91d2b78)
                #4  0x0000561303565ee8 _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9134ee8)
                #5  0x00005613035ad0d5 _ZN4base8internal12WorkerThread8Delegate11WaitForWorkEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c0d5)
                #6  0x00005613035adc4b _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917cc4b)
                #7  0x00005613035ad9fd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c9fd)
                #8  0x00005613035ad89c _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c89c)
                #9  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #10 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #11 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13956:
                #0  0x00007f98eff14d90 ppoll (libc.so.6 + 0x114d90)
                #1  0x00007f98f10233a8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x653a8)
                #2  0x00007f98f1023da7 g_main_loop_run (libglib-2.0.so.0 + 0x65da7)
                #3  0x00007f98f0b3f64e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x13f64e)
                #4  0x00007f98f1056c2d g_thread_proxy (libglib-2.0.so.0 + 0x98c2d)
                #5  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13986:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe9a302 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a302)
                #2  0x00005613035cc9d9 _ZN4base17ConditionVariable9TimedWaitERKNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919b9d9)
                #3  0x0000561303603b78 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91d2b78)
                #4  0x0000561303565ee8 _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9134ee8)
                #5  0x00005613035ad0d5 _ZN4base8internal12WorkerThread8Delegate11WaitForWorkEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c0d5)
                #6  0x00005613035adc4b _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917cc4b)
                #7  0x00005613035ad9fd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c9fd)
                #8  0x00005613035ad89c _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c89c)
                #9  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #10 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #11 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13952:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe99f89 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99f89)
                #2  0x00007f98e2a12c09 cnd_wait (libgallium-25.1.4.so + 0x612c09)
                #3  0x00007f98e29db18b util_queue_thread_func (libgallium-25.1.4.so + 0x5db18b)
                #4  0x00007f98e2a12b38 impl_thrd_routine (libgallium-25.1.4.so + 0x612b38)
                #5  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13959:
                #0  0x00007f98eff158eb unlinkat (libc.so.6 + 0x1158eb)
                #1  0x00005613035ea255 _ZN4base12_GLOBAL__N_112DoDeleteFileEiPKcb.llvm.13147971601037802779 (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91b9255)
                #2  0x00005613035ea3b1 _ZN4base12_GLOBAL__N_112DoDeleteFileEiPKcb.llvm.13147971601037802779 (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91b93b1)
                #3  0x00005613035e46c2 _ZN4base21DeletePathRecursivelyERKNS_8FilePathE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91b36c2)
                #4  0x00005613035d9d80 _ZN4base12_GLOBAL__N_111RunAndReplyENS_12OnceCallbackIFbvEEENS1_IFvbEEE.8506451d970b555ff3e9894e722ebc23 (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91a8d80)
                #5  0x0000561303569b2e _ZN4base13TaskAnnotator11RunTaskImplERNS_11PendingTaskE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9138b2e)
                #6  0x0000561303598f19 _ZN4base8internal11TaskTracker21RunContinueOnShutdownERNS0_4TaskERKNS_10TaskTraitsEPNS0_10TaskSourceERKNS0_13SequenceTokenE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9167f19)
                #7  0x0000561303598b16 _ZN4base8internal11TaskTracker7RunTaskENS0_4TaskEPNS0_10TaskSourceERKNS_10TaskTraitsE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9167b16)
                #8  0x0000561303598503 _ZN4base8internal11TaskTracker17RunAndPopNextTaskENS0_20RegisteredTaskSourceE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9167503)
                #9  0x00005613035aded2 _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917ced2)
                #10 0x00005613035ad9fd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c9fd)
                #11 0x00005613035ad89c _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c89c)
                #12 0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #13 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #14 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13937:
                #0  0x00007f98eff1098e fstatat64 (libc.so.6 + 0x11098e)
                #1  0x00005613035cbba1 _ZN4base4File4StatERKNS_8FilePathEP4stat (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919aba1)
                #2  0x00005613035e2f85 _ZN4base14FileEnumerator4NextEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91b1f85)
                #3  0x000056130038bba6 _ZN7content12_GLOBAL__N_131RemoveOldBlobStorageDirectoriesEN4base8FilePathERKS2_.77579299732532bc6d506e49b0511f38 (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x5f5aba6)
                #4  0x000056130038cf45 _ZN4base8internal7InvokerINS0_13FunctorTraitsIOPFvNS_8FilePathERKS3_EJOS3_S9_EEENS0_9BindStateILb0ELb1ELb0ES7_JS3_S3_EEEFvvEE7RunOnceEPNS0_13BindStateBaseE.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x5f5bf45)
                #5  0x0000561303569b2e _ZN4base13TaskAnnotator11RunTaskImplERNS_11PendingTaskE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9138b2e)
                #6  0x0000561303599029 _ZN4base8internal11TaskTracker17RunSkipOnShutdownERNS0_4TaskERKNS_10TaskTraitsEPNS0_10TaskSourceERKNS0_13SequenceTokenE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9168029)
                #7  0x0000561303598b38 _ZN4base8internal11TaskTracker7RunTaskENS0_4TaskEPNS0_10TaskSourceERKNS_10TaskTraitsE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9167b38)
                #8  0x0000561303598503 _ZN4base8internal11TaskTracker17RunAndPopNextTaskENS0_20RegisteredTaskSourceE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9167503)
                #9  0x00005613035aded2 _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917ced2)
                #10 0x00005613035ad9fd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c9fd)
                #11 0x00005613035ad89c _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c89c)
                #12 0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #13 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #14 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13938:
                #0  0x00007f98eff1429b mkdir (libc.so.6 + 0x11429b)
                #1  0x00005613035e7c26 _ZN4base26CreateDirectoryAndGetErrorERKNS_8FilePathEPNS_4File5ErrorE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91b6c26)
                #2  0x0000561305620ed6 _ZN7storage12_GLOBAL__N_130CalculateBlobStorageLimitsImplERKN4base8FilePathEbNSt4__Cr8optionalImEE.8ee4a4aae77a4c10d228b3311a2542d9 (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0xb1efed6)
                #3  0x00005613056221ff _ZN4base8internal7InvokerINS0_13FunctorTraitsIOPFN7storage17BlobStorageLimitsERKNS_8FilePathEbNSt4__Cr8optionalImEEEJOS5_ObOSA_EEENS0_9BindStateILb0ELb1ELb0ESC_JS5_bSA_EEEFS4_vEE7RunOnceEPNS0_13BindStateBaseE.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0xb1f11ff)
                #4  0x000056130562422a _ZN4base8internal20ReturnAsParamAdapterIN7storage17BlobStorageLimitsEEEvNS_12OnceCallbackIFT_vEEEPNSt4__Cr10unique_ptrIS5_NS8_14default_deleteIS5_EEEE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0xb1f322a)
                #5  0x00005613035958aa _ZN4base8internal21PostTaskAndReplyRelay19RunTaskAndPostReplyES1_ (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91648aa)
                #6  0x0000561303595a0e _ZN4base8internal7InvokerINS0_13FunctorTraitsIOPFvNS0_21PostTaskAndReplyRelayEEJOS3_EEENS0_9BindStateILb0ELb1ELb0ES5_JS3_EEEFvvEE7RunOnceEPNS0_13BindStateBaseE.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9164a0e)
                #7  0x0000561303569b2e _ZN4base13TaskAnnotator11RunTaskImplERNS_11PendingTaskE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9138b2e)
                #8  0x0000561303599029 _ZN4base8internal11TaskTracker17RunSkipOnShutdownERNS0_4TaskERKNS_10TaskTraitsEPNS0_10TaskSourceERKNS0_13SequenceTokenE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9168029)
                #9  0x0000561303598b38 _ZN4base8internal11TaskTracker7RunTaskENS0_4TaskEPNS0_10TaskSourceERKNS_10TaskTraitsE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9167b38)
                #10 0x0000561303598503 _ZN4base8internal11TaskTracker17RunAndPopNextTaskENS0_20RegisteredTaskSourceE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9167503)
                #11 0x00005613035aded2 _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917ced2)
                #12 0x00005613035ad9fd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c9fd)
                #13 0x00005613035ad89c _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c89c)
                #14 0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #15 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #16 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13976:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe9a302 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a302)
                #2  0x00005613035cc9d9 _ZN4base17ConditionVariable9TimedWaitERKNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919b9d9)
                #3  0x0000561303603b78 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91d2b78)
                #4  0x0000561303565ee8 _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9134ee8)
                #5  0x00005613035ad0d5 _ZN4base8internal12WorkerThread8Delegate11WaitForWorkEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c0d5)
                #6  0x00005613035adc4b _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917cc4b)
                #7  0x00005613035ad9fd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c9fd)
                #8  0x00005613035ad89c _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c89c)
                #9  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #10 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #11 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13954:
                #0  0x00007f98eff20c3d syscall (libc.so.6 + 0x120c3d)
                #1  0x00007f98f10564b9 g_cond_wait (libglib-2.0.so.0 + 0x984b9)
                #2  0x00007f98f0fe7b7b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29b7b)
                #3  0x00007f98f1056f1f g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x98f1f)
                #4  0x00007f98f1056c2d g_thread_proxy (libglib-2.0.so.0 + 0x98c2d)
                #5  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13934:
                #0  0x00007f98eff0a87b wait4 (libc.so.6 + 0x10a87b)
                #1  0x00005613035f183d _ZNK4base7Process26WaitForExitWithTimeoutImplEiPiNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91c083d)
                #2  0x00005613035f38b1 _ZN4base12_GLOBAL__N_116BackgroundReaper10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91c28b1)
                #3  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #4  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #5  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13987:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe9a302 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a302)
                #2  0x00005613035cc9d9 _ZN4base17ConditionVariable9TimedWaitERKNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919b9d9)
                #3  0x0000561303603b78 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91d2b78)
                #4  0x0000561303565ee8 _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9134ee8)
                #5  0x00005613035ad0d5 _ZN4base8internal12WorkerThread8Delegate11WaitForWorkEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c0d5)
                #6  0x00005613035adc4b _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917cc4b)
                #7  0x00005613035ad9fd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c9fd)
                #8  0x00005613035ad89c _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c89c)
                #9  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #10 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #11 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13965:
                #0  0x00007f98eff2357a epoll_wait (libc.so.6 + 0x12357a)
                #1  0x00005613035ff7af _ZN4base16MessagePumpEpoll18WaitForEpollEventsENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91ce7af)
                #2  0x00005613035ff3c5 _ZN4base16MessagePumpEpoll3RunEPNS_11MessagePump8DelegateE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91ce3c5)
                #3  0x000056130358f98e _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x915e98e)
                #4  0x0000561303545dc5 _ZN4base7RunLoop3RunERKNS_8LocationE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9114dc5)
                #5  0x00005613035b62b8 _ZN4base6Thread3RunEPNS_7RunLoopE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91852b8)
                #6  0x00005613035b666a _ZN4base6Thread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x918566a)
                #7  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #8  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #9  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13967:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe99f89 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99f89)
                #2  0x00005613035cc7a0 _ZN4base17ConditionVariable4WaitEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919b7a0)
                #3  0x0000561303603bb4 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91d2bb4)
                #4  0x0000561303565ee8 _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9134ee8)
                #5  0x000056130350ba4f _ZN4base18MessagePumpDefault3RunEPNS_11MessagePump8DelegateE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x90daa4f)
                #6  0x000056130358f98e _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x915e98e)
                #7  0x0000561303545dc5 _ZN4base7RunLoop3RunERKNS_8LocationE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9114dc5)
                #8  0x00005613035b62b8 _ZN4base6Thread3RunEPNS_7RunLoopE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91852b8)
                #9  0x00005613035b666a _ZN4base6Thread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x918566a)
                #10 0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #11 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #12 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13974:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe9a302 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a302)
                #2  0x00005613035cc9d9 _ZN4base17ConditionVariable9TimedWaitERKNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919b9d9)
                #3  0x0000561303603b78 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91d2b78)
                #4  0x0000561303565ee8 _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9134ee8)
                #5  0x00005613035ad0d5 _ZN4base8internal12WorkerThread8Delegate11WaitForWorkEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c0d5)
                #6  0x00005613035adc4b _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917cc4b)
                #7  0x00005613035ada2d _ZN4base8internal12WorkerThread15RunSharedWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917ca2d)
                #8  0x00005613035ad8f1 _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c8f1)
                #9  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #10 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #11 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13936:
                #0  0x00007f98eff2357a epoll_wait (libc.so.6 + 0x12357a)
                #1  0x00005613035ff7af _ZN4base16MessagePumpEpoll18WaitForEpollEventsENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91ce7af)
                #2  0x00005613035ff3c5 _ZN4base16MessagePumpEpoll3RunEPNS_11MessagePump8DelegateE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91ce3c5)
                #3  0x000056130358f98e _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x915e98e)
                #4  0x0000561303545dc5 _ZN4base7RunLoop3RunERKNS_8LocationE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9114dc5)
                #5  0x000056130359da28 _ZN4base8internal13ServiceThread3RunEPNS_7RunLoopE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x916ca28)
                #6  0x00005613035b666a _ZN4base6Thread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x918566a)
                #7  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #8  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #9  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13995:
                #0  0x00007f98eff20c3d syscall (libc.so.6 + 0x120c3d)
                #1  0x00007f98f10564b9 g_cond_wait (libglib-2.0.so.0 + 0x984b9)
                #2  0x00007f98f0fe7b7b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29b7b)
                #3  0x00007f98f0fe8058 g_async_queue_pop (libglib-2.0.so.0 + 0x2a058)
                #4  0x00007f98ee940515 fc_thread_func (libpangoft2-1.0.so.0 + 0xe515)
                #5  0x00007f98f1056c2d g_thread_proxy (libglib-2.0.so.0 + 0x98c2d)
                #6  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #7  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13943:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe9a302 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a302)
                #2  0x00005613035cc9d9 _ZN4base17ConditionVariable9TimedWaitERKNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919b9d9)
                #3  0x0000561303603b78 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91d2b78)
                #4  0x0000561303565ee8 _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9134ee8)
                #5  0x000056130350bb10 _ZN4base18MessagePumpDefault3RunEPNS_11MessagePump8DelegateE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x90dab10)
                #6  0x000056130358f98e _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x915e98e)
                #7  0x0000561303545dc5 _ZN4base7RunLoop3RunERKNS_8LocationE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9114dc5)
                #8  0x00005613035b62b8 _ZN4base6Thread3RunEPNS_7RunLoopE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91852b8)
                #9  0x00005613035b666a _ZN4base6Thread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x918566a)
                #10 0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #11 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #12 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13955:
                #0  0x00007f98eff14d90 ppoll (libc.so.6 + 0x114d90)
                #1  0x00007f98f10233a8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x653a8)
                #2  0x00007f98f1023b4f g_main_context_iteration (libglib-2.0.so.0 + 0x65b4f)
                #3  0x00007f98f1023ba1 glib_worker_main (libglib-2.0.so.0 + 0x65ba1)
                #4  0x00007f98f1056c2d g_thread_proxy (libglib-2.0.so.0 + 0x98c2d)
                #5  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13960:
                #0  0x00007f98eff1098e fstatat64 (libc.so.6 + 0x11098e)
                #1  0x00005613035ea123 _ZN4base12_GLOBAL__N_112DoDeleteFileEiPKcb.llvm.13147971601037802779 (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91b9123)
                #2  0x00005613035e46c2 _ZN4base21DeletePathRecursivelyERKNS_8FilePathE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91b36c2)
                #3  0x000056130199dd43 _ZN20webrtc_event_logging27WebRtcRemoteEventLogManager44RemovePendingLogsForNotEnabledBrowserContextEmRKN4base8FilePathE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x756cd43)
                #4  0x000056130199098a _ZN20webrtc_event_logging21WebRtcEventLogManager55RemovePendingRemoteBoundLogsForNotEnabledBrowserContextEmRKN4base8FilePathENS1_12OnceCallbackIFvvEEE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x755f98a)
                #5  0x0000561303569b2e _ZN4base13TaskAnnotator11RunTaskImplERNS_11PendingTaskE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9138b2e)
                #6  0x0000561303599029 _ZN4base8internal11TaskTracker17RunSkipOnShutdownERNS0_4TaskERKNS_10TaskTraitsEPNS0_10TaskSourceERKNS0_13SequenceTokenE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9168029)
                #7  0x0000561303598b38 _ZN4base8internal11TaskTracker7RunTaskENS0_4TaskEPNS0_10TaskSourceERKNS_10TaskTraitsE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9167b38)
                #8  0x0000561303598503 _ZN4base8internal11TaskTracker17RunAndPopNextTaskENS0_20RegisteredTaskSourceE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9167503)
                #9  0x00005613035aded2 _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917ced2)
                #10 0x00005613035ad9fd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c9fd)
                #11 0x00005613035ad89c _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c89c)
                #12 0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #13 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #14 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13940:
                #0  0x00007f98eff147bd __poll (libc.so.6 + 0x1147bd)
                #1  0x00005613035d2315 _ZN4base12_GLOBAL__N_127InotifyReaderThreadDelegate10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91a1315)
                #2  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #3  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #4  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13966:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe99f89 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99f89)
                #2  0x00005613035cc7a0 _ZN4base17ConditionVariable4WaitEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919b7a0)
                #3  0x000056130513c926 _ZThn8_N2cc27SingleThreadTaskGraphRunner3RunEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0xad0b926)
                #4  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #5  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13942:
                #0  0x00007f98eff2357a epoll_wait (libc.so.6 + 0x12357a)
                #1  0x00005613035ff7af _ZN4base16MessagePumpEpoll18WaitForEpollEventsENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91ce7af)
                #2  0x00005613035ff3c5 _ZN4base16MessagePumpEpoll3RunEPNS_11MessagePump8DelegateE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91ce3c5)
                #3  0x000056130358f98e _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x915e98e)
                #4  0x0000561303545dc5 _ZN4base7RunLoop3RunERKNS_8LocationE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9114dc5)
                #5  0x00005613003f18d3 _ZN7content22BrowserProcessIOThread3RunEPN4base7RunLoopE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x5fc08d3)
                #6  0x00005613035b666a _ZN4base6Thread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x918566a)
                #7  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #8  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #9  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13953:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe99f89 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99f89)
                #2  0x00007f98e2a12c09 cnd_wait (libgallium-25.1.4.so + 0x612c09)
                #3  0x00007f98e29db18b util_queue_thread_func (libgallium-25.1.4.so + 0x5db18b)
                #4  0x00007f98e2a12b38 impl_thrd_routine (libgallium-25.1.4.so + 0x612b38)
                #5  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13957:
                #0  0x00007f98eff2357a epoll_wait (libc.so.6 + 0x12357a)
                #1  0x00005613035ff7af _ZN4base16MessagePumpEpoll18WaitForEpollEventsENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91ce7af)
                #2  0x00005613035ff3c5 _ZN4base16MessagePumpEpoll3RunEPNS_11MessagePump8DelegateE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91ce3c5)
                #3  0x000056130358f98e _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x915e98e)
                #4  0x0000561303545dc5 _ZN4base7RunLoop3RunERKNS_8LocationE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9114dc5)
                #5  0x00005613035b62b8 _ZN4base6Thread3RunEPNS_7RunLoopE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91852b8)
                #6  0x00005613035b666a _ZN4base6Thread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x918566a)
                #7  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #8  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #9  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13984:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe9a302 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a302)
                #2  0x00005613035cc9d9 _ZN4base17ConditionVariable9TimedWaitERKNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919b9d9)
                #3  0x0000561303603b78 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91d2b78)
                #4  0x0000561303565ee8 _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9134ee8)
                #5  0x00005613035ad0d5 _ZN4base8internal12WorkerThread8Delegate11WaitForWorkEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c0d5)
                #6  0x00005613035adc4b _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917cc4b)
                #7  0x00005613035ad9fd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c9fd)
                #8  0x00005613035ad89c _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c89c)
                #9  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #10 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #11 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13999:
                #0  0x00007f98eff20c3d syscall (libc.so.6 + 0x120c3d)
                #1  0x00007f98f10569a0 g_cond_wait_until (libglib-2.0.so.0 + 0x989a0)
                #2  0x00007f98f0fe7b3b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29b3b)
                #3  0x00007f98f0fe81f2 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a1f2)
                #4  0x00007f98f10570ff g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x990ff)
                #5  0x00007f98f1056c2d g_thread_proxy (libglib-2.0.so.0 + 0x98c2d)
                #6  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #7  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13958:
                #0  0x00007f98eff14e4a read (libc.so.6 + 0x114e4a)
                #1  0x00005613033612ee _ZN12_GLOBAL__N_116ShutdownDetector10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x8f302ee)
                #2  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #3  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #4  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13964:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe9a302 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a302)
                #2  0x00005613035cc9d9 _ZN4base17ConditionVariable9TimedWaitERKNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919b9d9)
                #3  0x0000561303603b78 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91d2b78)
                #4  0x0000561303565ee8 _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9134ee8)
                #5  0x00005613035ad0d5 _ZN4base8internal12WorkerThread8Delegate11WaitForWorkEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c0d5)
                #6  0x00005613035adc4b _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917cc4b)
                #7  0x00005613035ada5d _ZN4base8internal12WorkerThread18RunDedicatedWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917ca5d)
                #8  0x00005613035ad8fb _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c8fb)
                #9  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #10 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #11 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13988:
                #0  0x00007f98eff14d90 ppoll (libc.so.6 + 0x114d90)
                #1  0x00007f98f10233a8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x653a8)
                #2  0x00007f98f1023b4f g_main_context_iteration (libglib-2.0.so.0 + 0x65b4f)
                #3  0x00007f98e844936d dconf_gdbus_worker_thread (libdconfsettings.so + 0xd36d)
                #4  0x00007f98f1056c2d g_thread_proxy (libglib-2.0.so.0 + 0x98c2d)
                #5  0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13975:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe9a302 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a302)
                #2  0x00005613035cc9d9 _ZN4base17ConditionVariable9TimedWaitERKNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919b9d9)
                #3  0x0000561303603b78 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91d2b78)
                #4  0x0000561303565ee8 _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9134ee8)
                #5  0x00005613035ad0d5 _ZN4base8internal12WorkerThread8Delegate11WaitForWorkEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c0d5)
                #6  0x00005613035adc4b _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917cc4b)
                #7  0x00005613035ad9fd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c9fd)
                #8  0x00005613035ad89c _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c89c)
                #9  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #10 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #11 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13977:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe9a302 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a302)
                #2  0x00005613035cc9d9 _ZN4base17ConditionVariable9TimedWaitERKNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919b9d9)
                #3  0x0000561303603b78 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91d2b78)
                #4  0x0000561303565ee8 _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9134ee8)
                #5  0x00005613035ad0d5 _ZN4base8internal12WorkerThread8Delegate11WaitForWorkEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c0d5)
                #6  0x00005613035adc4b _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917cc4b)
                #7  0x00005613035ad9fd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c9fd)
                #8  0x00005613035ad89c _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c89c)
                #9  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #10 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #11 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13983:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe9a302 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a302)
                #2  0x00005613035cc9d9 _ZN4base17ConditionVariable9TimedWaitERKNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919b9d9)
                #3  0x0000561303603b78 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91d2b78)
                #4  0x0000561303565ee8 _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9134ee8)
                #5  0x00005613035ad0d5 _ZN4base8internal12WorkerThread8Delegate11WaitForWorkEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c0d5)
                #6  0x00005613035adc4b _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917cc4b)
                #7  0x00005613035ad9fd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c9fd)
                #8  0x00005613035ad89c _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c89c)
                #9  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #10 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #11 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13985:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe9a302 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a302)
                #2  0x00005613035cc9d9 _ZN4base17ConditionVariable9TimedWaitERKNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919b9d9)
                #3  0x0000561303603b78 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91d2b78)
                #4  0x0000561303565ee8 _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9134ee8)
                #5  0x00005613035ad0d5 _ZN4base8internal12WorkerThread8Delegate11WaitForWorkEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c0d5)
                #6  0x00005613035adc4b _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917cc4b)
                #7  0x00005613035ad9fd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c9fd)
                #8  0x00005613035ad89c _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c89c)
                #9  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #10 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #11 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)

                Stack trace of thread 13941:
                #0  0x00007f98efe97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f98efe9a302 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a302)
                #2  0x00005613035cc9d9 _ZN4base17ConditionVariable9TimedWaitERKNS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919b9d9)
                #3  0x0000561303603b78 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x91d2b78)
                #4  0x0000561303565ee8 _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x9134ee8)
                #5  0x00005613035ad0d5 _ZN4base8internal12WorkerThread8Delegate11WaitForWorkEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c0d5)
                #6  0x00005613035adc4b _ZN4base8internal12WorkerThread9RunWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917cc4b)
                #7  0x00005613035ada2d _ZN4base8internal12WorkerThread15RunSharedWorkerEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917ca2d)
                #8  0x00005613035ad8f1 _ZN4base8internal12WorkerThread10ThreadMainEv (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x917c8f1)
                #9  0x00005613035cd2cd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium + 0x919c2cd)
                #10 0x00007f98efe9af08 start_thread (libc.so.6 + 0x9af08)
                #11 0x00007f98eff230ac __clone3 (libc.so.6 + 0x1230ac)
                ELF object binary architecture: AMD x86-64

GNU gdb (GDB) 16.3
Copyright (C) 2024 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium...
(No debugging symbols found in /nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium)

warning: Can't open file /dev/shm/.org.chromium.Chromium.tn0jqA (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.KxxcNm (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.1nGeu9 (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.tub6zD (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.bN8l0R (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.DLCprh (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.QyAFYa (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.raKSSI (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.D4B78h (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.fH623V (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.jYrHha (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.WYYrjp (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.a7Uz8T (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.t1FPyU (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.fzOfj6 (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.S8gdby (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.BlNoT1 (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.9EOCSv (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.7i7XDe (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.LCFWiS (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.OByhOG (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.uTw3nT (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.AYJUV6 (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.b9DVP9 (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.tAn4Rr (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.GqPjEV (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.1V9jLm (deleted) during file-backed mapping note processing

warning: Can't open file anon_inode:i915.gem during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.S01BmZ (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.IikSd0 (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.l1j8YC (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.wz2GYT (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.eNVY5N (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.3AVubQ (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.uPkHlZ (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.sg6rUM (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.K64waV (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.Xo9hYV (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.bXSB8c (deleted) during file-backed mapping note processing
[New LWP 13961]
[New LWP 13935]
[New LWP 13919]
[New LWP 13928]
[New LWP 13962]
[New LWP 13939]
[New LWP 13963]
[New LWP 13956]
[New LWP 13986]
[New LWP 13952]
[New LWP 13959]
[New LWP 13937]
[New LWP 13938]
[New LWP 13976]
[New LWP 13954]
[New LWP 13934]
[New LWP 13987]
[New LWP 13965]
[New LWP 13967]
[New LWP 13974]
[New LWP 13936]
[New LWP 13995]
[New LWP 13943]
[New LWP 13955]
[New LWP 13960]
[New LWP 13940]
[New LWP 13966]
[New LWP 13942]
[New LWP 13953]
--Type <RET> for more, q to quit, c to continue without paging--
[New LWP 13957]
[New LWP 13984]
[New LWP 13999]
[New LWP 13958]
[New LWP 13964]
[New LWP 13988]
[New LWP 13975]
[New LWP 13977]
[New LWP 13983]
[New LWP 13985]
[New LWP 13941]
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libthread_db.so.1".
Core was generated by `/nix/store/nhsab1bykrvw66abrd7jc5r7mm0rzckn-ungoogled-chromium-unwrapped-137.0.7151.119/libexec/chromium/chromium --app=https://eon.tv/login\ --load-extension=/nix/store/0sk39gbgwnzrj1k18w557p750zp7w0d6-my-local-extension-1.0.0\ --user-data-dir=/home/tvbox/chromium-eon-profile --load-extension=/nix/store/0sk39gbgwnzrj1k18w557p750zp7w0d6-my-local-extension-1.0.0\ --user-data-dir=/home/tvbox/chromium-eon-profile --user-data-dir=/home/tvbox/chromium-eon-profile'.
Program terminated with signal SIGBUS, Bus error.
#0  0x000056130351a390 in base::HistogramSamples::AccumulateSingleSample(int, int, unsigned long) ()
[Current thread is 1 (Thread 0x7f98d2c006c0 (LWP 13961))]
warning: File "/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0.8400.2-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib".
To enable execution of this file add
	add-auto-load-safe-path /nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so.0.8400.2-gdb.py
line to your configuration file "/home/tvbox/.config/gdb/gdbinit".
To completely disable this security protection add
	set auto-load safe-path /
line to your configuration file "/home/tvbox/.config/gdb/gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
	info "(gdb)Auto-loading safe path"
warning: File "/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libglib-2.0.so.0.8400.2-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib".
#0  0x000056130351a390 in base::HistogramSamples::AccumulateSingleSample(int, int, unsigned long) ()
#1  0x0000561303523996 in base::SampleVectorBase::Accumulate(int, int) ()
#2  0x00005613035144f2 in base::Histogram::Add(int) ()
#3  0x0000561300ee1d85 in storage::ServiceWorkerDatabase::GetRegistrationsForStorageKey(blink::StorageKey const&, std::__Cr::vector<mojo::StructPtr<storage::mojom::ServiceWorkerRegistrationData>, std::__Cr::allocator<mojo::StructPtr<storage::mojom::ServiceWorkerRegistrationData> > >*, std::__Cr::vector<std::__Cr::vector<mojo::StructPtr<storage::mojom::ServiceWorkerResourceRecord>, std::__Cr::allocator<mojo::StructPtr<storage::mojom::ServiceWorkerResourceRecord> > >, std::__Cr::allocator<std::__Cr::vector<mojo::StructPtr<storage::mojom::ServiceWorkerResourceRecord>, std::__Cr::allocator<mojo::StructPtr<storage::mojom::ServiceWorkerResourceRecord> > > > >*) ()
#4  0x0000561300efd376 in storage::ServiceWorkerStorage::FindRegistrationForScope(GURL const&, blink::StorageKey const&, base::OnceCallback<void (mojo::StructPtr<storage::mojom::ServiceWorkerRegistrationData>, std::__Cr::unique_ptr<std::__Cr::vector<mojo::StructPtr<storage::mojom::ServiceWorkerResourceRecord>, std::__Cr::allocator<mojo::StructPtr<storage::mojom::ServiceWorkerResourceRecord> > >, std::__Cr::default_delete<std::__Cr::vector<mojo::StructPtr<storage::mojom::ServiceWorkerResourceRecord>, std::__Cr::allocator<mojo::StructPtr<storage::mojom::ServiceWorkerResourceRecord> > > > >, storage::mojom::ServiceWorkerDatabaseStatus)>) ()
#5  0x00005612feb49ec3 in storage::mojom::ServiceWorkerStorageControlStubDispatch::AcceptWithResponder(storage::mojom::ServiceWorkerStorageControl*, mojo::Message*, std::__Cr::unique_ptr<mojo::MessageReceiverWithStatus, std::__Cr::default_delete<mojo::MessageReceiverWithStatus> >) ()
#6  0x00005613034ca62e in mojo::InterfaceEndpointClient::HandleIncomingMessageThunk::Accept(mojo::Message*) ()
#7  0x00005613034d28ca in mojo::MessageDispatcher::Accept(mojo::Message*) ()
#8  0x00005613034cc89d in mojo::InterfaceEndpointClient::HandleIncomingMessage(mojo::Message*) ()
#9  0x00005613034d70e3 in mojo::internal::MultiplexRouter::ProcessIncomingMessage(mojo::internal::MultiplexRouter::MessageWrapper*, mojo::internal::MultiplexRouter::ClientCallBehavior, base::SequencedTaskRunner*) ()
--Type <RET> for more, q to quit, c to continue without paging--
#10 0x00005613034d679f in mojo::internal::MultiplexRouter::Accept(mojo::Message*) ()
#11 0x00005613034d28ca in mojo::MessageDispatcher::Accept(mojo::Message*) ()
#12 0x00005613034c8082 in mojo::Connector::DispatchMessage(mojo::ScopedHandleBase<mojo::MessageHandle>) ()
#13 0x00005613034c877e in mojo::Connector::ReadAllAvailableMessages() ()
#14 0x00005613034c8545 in mojo::Connector::OnWatcherHandleReady(char const*, unsigned int) ()
#15 0x00005612feae1d35 in mojo::SimpleWatcher::DiscardReadyState(base::RepeatingCallback<void (unsigned int)> const&, unsigned int, mojo::HandleSignalsState const&) ()
#16 0x00005613039a42f5 in mojo::SimpleWatcher::OnHandleReady(int, unsigned int, mojo::HandleSignalsState const&) ()
#17 0x0000561303569b2e in base::TaskAnnotator::RunTaskImpl(base::PendingTask&) ()
#18 0x0000561303599139 in base::internal::TaskTracker::RunBlockShutdown(base::internal::Task&, base::TaskTraits const&, base::internal::TaskSource*, base::internal::SequenceToken const&) ()
#19 0x0000561303598b67 in base::internal::TaskTracker::RunTask(base::internal::Task, base::internal::TaskSource*, base::TaskTraits const&) ()
#20 0x0000561303598503 in base::internal::TaskTracker::RunAndPopNextTask(base::internal::RegisteredTaskSource) ()
#21 0x00005613035aded2 in base::internal::WorkerThread::RunWorker() ()
#22 0x00005613035ad9fd in base::internal::WorkerThread::RunPooledWorker() ()
#23 0x00005613035ad89c in base::internal::WorkerThread::ThreadMain() ()
#24 0x00005613035cd2cd in base::(anonymous namespace)::ThreadFunc(void*) [clone .a67435033112019129ad5c28ddc47327] [clone .cfi] ()
#25 0x00007f98efe9af08 in start_thread () from /nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libc.so.6
#26 0x00007f98eff230ac in __clone3 () from /nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libc.so.6

```
