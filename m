From: "GameDungeon" <GameDungeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bindfs: incompatibility with fuse3 results in many different packages crash with SIGBUS
Date: Fri, 27 Jun 2025 17:28:09 +0000
Message-ID: <420513.c3013873277@nixpkgs.nixlore.dev>
In-Reply-To: <420513@nixpkgs.nixlore.dev>
References: <420513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420513#issuecomment-3013873277
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the core dump from when I was trying to update my way out of the problem. I can get you more if need be. I have a lot :(
```
           PID: 144575 (nix)
           UID: 1000 (game)
           GID: 100 (users)
        Signal: 7 (BUS)
     Timestamp: Thu 2025-06-26 14:37:05 CDT (21h ago)
  Command Line: /run/current-system/sw/bin/nix flake update
    Executable: /nix/store/p498cb4g05qzc792i60qsfdc248g02gy-nix-2.28.3/bin/nix
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-graphical.slice/kitty-18514-0.scope
          Unit: user@1000.service
     User Unit: kitty-18514-0.scope
         Slice: user-1000.slice
     Owner UID: 1000 (game)
       Boot ID: c486323157a34cafaae02d8afd2d8080
    Machine ID: 6b017af0ec8d40319a241806f5a24a1f
      Hostname: laptop
       Storage: /var/lib/systemd/coredump/core.nix.1000.c486323157a34cafaae02d8afd2d8080.144575.1750966625000000.zst (present)
  Size on Disk: 1.7M
       Message: Process 144575 (nix) of user 1000 dumped core.
                
                Module /nix/store/p498cb4g05qzc792i60qsfdc248g02gy-nix-2.28.3/bin/nix without build-id.
                Module libtbbmalloc.so.2 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libunistring.so.5 without build-id.
                Module libattr.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libllhttp.so.9.3 without build-id.
                Module libaws-c-common.so.1 without build-id.
                Module libaws-c-sdkutils.so.1.0.0 without build-id.
                Module libaws-c-compression.so.1.0.0 without build-id.
                Module libaws-checksums.so.1.0.0 without build-id.
                Module libaws-c-cal.so.1.0.0 without build-id.
                Module libs2n.so.1 without build-id.
                Module libaws-c-io.so.1.0.0 without build-id.
                Module libaws-c-http.so.1.0.0 without build-id.
                Module libaws-c-auth.so.1.0.0 without build-id.
                Module libaws-c-s3.so.0unstable without build-id.
                Module libaws-c-event-stream.so.1.0.0 without build-id.
                Module libaws-c-mqtt.so.1.0.0 without build-id.
                Module libaws-crt-cpp.so without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libtbb.so.12 without build-id.
                Module libxml2.so.16 without build-id.
                Module liblzma.so.5 without build-id.
                Module libz.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module libacl.so.1 without build-id.
                Module libeditline.so.1 without build-id.
                Module liblowdown.so.1 without build-id.
                Module libgit2.so.1.9 without build-id.
                Module libaws-cpp-sdk-core.so without build-id.
                Module libaws-cpp-sdk-s3.so without build-id.
                Module libaws-cpp-sdk-transfer.so without build-id.
                Module libseccomp.so.2 without build-id.
                Module libboost_context.so.1.87.0 without build-id.
                Module libcpuid.so.17 without build-id.
                Module libbrotlienc.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libblake3.so.0 without build-id.
                Module libarchive.so.13 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libnixcmd.so without build-id.
                Module libnixmain.so without build-id.
                Module libnixflake.so without build-id.
                Module libnixfetchers.so without build-id.
                Module libnixexpr.so without build-id.
                Module libnixstore.so without build-id.
                Module libnixutil.so without build-id.
                Stack trace of thread 144575:
                #0  0x00007f288a59a7ef pack_entry_find_offset (libgit2.so.1.9 + 0xc67ef)
                #1  0x00007f288a59eb96 git_pack_entry_find (libgit2.so.1.9 + 0xcab96)
                #2  0x00007f288a59123e pack_entry_find (libgit2.so.1.9 + 0xbd23e)
                #3  0x00007f288a591377 pack_backend__freshen (libgit2.so.1.9 + 0xbd377)
                #4  0x00007f288a587eb8 odb_freshen_1 (libgit2.so.1.9 + 0xb3eb8)
                #5  0x00007f288a58c1e8 git_odb_stream_finalize_write (libgit2.so.1.9 + 0xb81e8)
                #6  0x00007f288a523439 write_file_stream (libgit2.so.1.9 + 0x4f439)
                #7  0x00007f288a523a1b git_blob__create_from_paths (libgit2.so.1.9 + 0x4fa1b)
                #8  0x00007f288a5242f0 git_blob_create_from_stream_commit (libgit2.so.1.9 + 0x502f0)
                #9  0x00007f288c14f2a2 _ZN3nix27GitFileSystemObjectSinkImpl17createRegularFileERKNS_9CanonPathESt8functionIFvRNS_21CreateRegularFileSinkEEE (libnixfetchers.so + 0xbc2a2)
                #10 0x00007f288c96a738 _ZN3nix19unpackTarfileToSinkERNS_10TarArchiveERNS_28ExtendedFileSystemObjectSinkE (libnixutil.so + 0x16a738)
                #11 0x00007f288c186dd0 _ZNK3nix8fetchers21GitArchiveInputScheme15downloadArchiveENS_3refINS_5StoreEEENS0_5InputE (libnixfetchers.so + 0xf3dd0)
                #12 0x00007f288c187e7d _ZNK3nix8fetchers21GitArchiveInputScheme11getAccessorENS_3refINS_5StoreEEERKNS0_5InputE (libnixfetchers.so + 0xf4e7d)
                #13 0x00007f288c124575 _ZNK3nix8fetchers5Input20getAccessorUncheckedENS_3refINS_5StoreEEE (libnixfetchers.so + 0x91575)
                #14 0x00007f288c126654 _ZNK3nix8fetchers5Input11getAccessorENS_3refINS_5StoreEEE (libnixfetchers.so + 0x93654)
                #15 0x00007f288c7957d7 _ZNK3nix8FlakeRef9lazyFetchENS_3refINS_5StoreEEE (libnixflake.so + 0x7c7d7)
                #16 0x00007f288c77cc8e _ZN3nix5flakeL21fetchOrSubstituteTreeERNS_9EvalStateERKNS_8FlakeRefENS_8fetchers13UseRegistriesERSt3mapIS3_NS0_12FetchedFlakeESt4lessIS3_ESaISt4pairIS4_S9_EEE (libnixflake.so + 0x63c8e)
                #17 0x00007f288c78079a _ZN3nix5flakeL8getFlakeERNS_9EvalStateERKNS_8FlakeRefENS_8fetchers13UseRegistriesERSt3mapIS3_NS0_12FetchedFlakeESt4lessIS3_ESaISt4pairIS4_S9_EEERKSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaISN_EE (libnixflake.so + 0x6779a)
                #18 0x00007f288c783791 _ZZN3nix5flake9lockFlakeERKNS0_8SettingsERNS_9EvalStateERKNS_8FlakeRefERKNS0_9LockFlagsEENKUlRKSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEENS0_10FlakeInputESt4lessISI_ESaISt4pairIKSI_SJ_EEENS_3refINS0_4NodeEEERKSt6vectorISI_SaISI_EESt10shared_ptrIKSU_ES10_RKNS_10SourcePathEbE_clESS_SV_S10_S13_S10_S16_b (libnixflake.so + 0x6a791)
                #19 0x00007f288c7845a6 _ZNSt17_Function_handlerIFvRKSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEN3nix5flake10FlakeInputESt4lessIS6_ESaISt4pairIKS6_S9_EEENS7_3refINS8_4NodeEEERKSt6vectorIS6_SaIS6_EESt10shared_ptrIKSK_ESQ_RKNS7_10SourcePathEbEZNS8_9lockFlakeERKNS8_8SettingsERNS7_9EvalStateERKNS7_8FlakeRefERKNS8_9LockFlagsEEUlSI_SL_SQ_ST_SQ_SW_bE_E9_M_invokeERKSt9_Any_dataSI_OSL_SQ_OST_SQ_SW_Ob (libnixflake.so + 0x6b5a6)
                #20 0x00007f288c784ffd _ZN3nix5flake9lockFlakeERKNS0_8SettingsERNS_9EvalStateERKNS_8FlakeRefERKNS0_9LockFlagsE (libnixflake.so + 0x6bffd)
                #21 0x000055b9c0493a32 _ZN12FlakeCommand9lockFlakeEv (/nix/store/p498cb4g05qzc792i60qsfdc248g02gy-nix-2.28.3/bin/nix + 0x18ba32)
                #22 0x000055b9c0493c19 _ZN14CmdFlakeUpdate3runEN3nix3refINS0_5StoreEEE (/nix/store/p498cb4g05qzc792i60qsfdc248g02gy-nix-2.28.3/bin/nix + 0x18bc19)
                #23 0x00007f288bd73fac _ZN3nix12StoreCommand3runEv (libnixcmd.so + 0x63fac)
                #24 0x000055b9c04cc19d _ZN3nix11mainWrappedEiPPc (/nix/store/p498cb4g05qzc792i60qsfdc248g02gy-nix-2.28.3/bin/nix + 0x1c419d)
                #25 0x00007f288ca55ac5 _ZN3nix16handleExceptionsERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt8functionIFvvEE (libnixmain.so + 0x3eac5)
                #26 0x000055b9c03d6955 main (/nix/store/p498cb4g05qzc792i60qsfdc248g02gy-nix-2.28.3/bin/nix + 0xce955)
                #27 0x00007f288b42a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                #28 0x00007f288b42a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                #29 0x000055b9c03dee45 _start (/nix/store/p498cb4g05qzc792i60qsfdc248g02gy-nix-2.28.3/bin/nix + 0xd6e45)
                
                Stack trace of thread 144578:
                #0  0x00007f288b497249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f288b49a632 pthread_cond_clockwait@GLIBC_2.30 (libc.so.6 + 0x9a632)
                #2  0x00007f288ca4f34b _ZZN3nix11ProgressBarC4EbENKUlvE_clEv (libnixmain.so + 0x3834b)
                #3  0x00007f288b8ed064 execute_native_thread_routine (libstdc++.so.6 + 0xed064)
                #4  0x00007f288b49af08 start_thread (libc.so.6 + 0x9af08)
                #5  0x00007f288b5230ac __clone3 (libc.so.6 + 0x1230ac)
                
                Stack trace of thread 144581:
                #0  0x00007f288b5147bd __poll (libc.so.6 + 0x1147bd)
                #1  0x00007f288ad98d78 Curl_poll (libcurl.so.4 + 0x7ad78)
                #2  0x00007f288ad8d4e0 multi_wait.part.0 (libcurl.so.4 + 0x6f4e0)
                #3  0x00007f288ad8d6eb curl_multi_wait (libcurl.so.4 + 0x6f6eb)
                #4  0x00007f288c44471e _ZN3nix16curlFileTransfer16workerThreadMainEv (libnixstore.so + 0x24471e)
                #5  0x00007f288c445afc _ZN3nix16curlFileTransfer17workerThreadEntryEv (libnixstore.so + 0x245afc)
                #6  0x00007f288b8ed064 execute_native_thread_routine (libstdc++.so.6 + 0xed064)
                #7  0x00007f288b49af08 start_thread (libc.so.6 + 0x9af08)
                #8  0x00007f288b5230ac __clone3 (libc.so.6 + 0x1230ac)
                
                Stack trace of thread 144577:
                #0  0x00007f288b442740 __sigtimedwait (libc.so.6 + 0x42740)
                #1  0x00007f288b441d5c sigwait (libc.so.6 + 0x41d5c)
                #2  0x00007f288c9a4223 _ZN3nixL19signalHandlerThreadE10__sigset_t (libnixutil.so + 0x1a4223)
                #3  0x00007f288c9a5c4d _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFv10__sigset_tES3_EEEEE6_M_runEv (libnixutil.so + 0x1a5c4d)
                #4  0x00007f288b8ed064 execute_native_thread_routine (libstdc++.so.6 + 0xed064)
                #5  0x00007f288b49af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f288b5230ac __clone3 (libc.so.6 + 0x1230ac)
                ELF object binary architecture: AMD x86-64
```
