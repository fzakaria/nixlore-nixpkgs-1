From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glight: init at 0.9.2
Date: Fri, 06 Jun 2025 09:17:11 +0000
Message-ID: <410800.c2948618536@nixpkgs.nixlore.dev>
In-Reply-To: <410800@nixpkgs.nixlore.dev>
References: <410800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410800#issuecomment-2948618536
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenLightingProject/ola/blob/e8c755cdb1aba608785cce501ff5cc86f866e6d6/ola/AutoStart.cpp#L118

Added `olad` to PATH with `makeWrapper`, now segfaulting:
```
common/network/TCPSocket.cpp:158: connect(127.0.0.1:9010): Connection refused
ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) Unknown PCM pulse
Could not open alsa device: beat finder is not working.
zsh: segmentation fault (core dumped)  ./result/bin/glight
```

```
olad[385266]: common/io/IOUtils.cpp:39: open(/dev/dmx0): No such file or directory
olad[385266]: plugins/opendmx/OpenDmxPlugin.cpp:80: Could not open /dev/dmx0 No such file or directory
olad[385266]: common/io/IOUtils.cpp:39: open(/dev/kldmx0): No such file or directory
olad[385266]: plugins/karate/KaratePlugin.cpp:79: Could not open /dev/kldmx0 No such file or directory
kernel: traps: .glight-wrapped[385255] general protection fault ip:7fbf18a9b274 sp:7ffd96522208 error:0 in libc.so.6[9b274,7fbf18a28000+176000]
[...]
                Stack trace of thread 385255:
                #0  0x00007fbf18a9b274 __pthread_mutex_lock@GLIBC_2.2.5 (libc.so.6 + 0x9b274)
                #1  0x00007fbf18776e47 _ZNK6google8protobuf14DescriptorPool14FindFileByNameERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE (libprotobuf.so.32 + 0x176e47)
                #2  0x00007fbf1877702c _ZNK6google8protobuf14DescriptorPool14FindFileByNameERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE (libprotobuf.so.32 + 0x17702c)
                #3  0x00007fbf1b49e389 _ZN3ola5proto30protobuf_AssignDesc_OlaServiceEv (libolacommon.so.0 + 0x164389)
                #4  0x00007fbf18a9d147 __pthread_once_slow.isra.0 (libc.so.6 + 0x9d147)
                #5  0x00007fbf18a9d1c1 pthread_once@GLIBC_2.2.5 (libc.so.6 + 0x9d1c1)
                #6  0x00007fbf1b4a0c3d _ZN3ola5proto16OlaServerService10descriptorEv (libolacommon.so.0 + 0x166c3d)
                #7  0x00007fbf1b4a13cd _ZN3ola5proto21OlaServerService_Stub15GetUniverseInfoEPNS_3rpc13RpcControllerEPKNS0_23OptionalUniverseRequestEPNS0_17UniverseInfoReplyEPNS_18Si>
                #8  0x00007fbf1b522e42 _ZN3ola6client13OlaClientCore17FetchUniverseListEPNS_18SingleUseCallback2IvRKNS0_6ResultERKSt6vectorINS0_11OlaUniverseESaIS7_EEEE (libola.so.1 >
                #9  0x0000000000656095 _ZN6glight7theatre13OlaConnection4OpenEv (/nix/store/y989a2bw7kpxdcr9ll09fyppkn7q81vj-glight-0.9.2/bin/.glight-wrapped + 0x256095)
                #10 0x0000000000656e7c _ZN6glight7theatre7devices11UniverseMap4OpenEv (/nix/store/y989a2bw7kpxdcr9ll09fyppkn7q81vj-glight-0.9.2/bin/.glight-wrapped + 0x256e7c)
                #11 0x000000000056dfe0 _ZN6glight3gui10MainWindowC1Ev (/nix/store/y989a2bw7kpxdcr9ll09fyppkn7q81vj-glight-0.9.2/bin/.glight-wrapped + 0x16dfe0)
                #12 0x00000000004d5f93 _ZN6glight3gui11Application3RunEiPPc (/nix/store/y989a2bw7kpxdcr9ll09fyppkn7q81vj-glight-0.9.2/bin/.glight-wrapped + 0xd5f93)
                #13 0x00000000004d4f42 main (/nix/store/y989a2bw7kpxdcr9ll09fyppkn7q81vj-glight-0.9.2/bin/.glight-wrapped + 0xd4f42)
                #14 0x00007fbf18a2a47e __libc_start_call_main (libc.so.6 + 0x2a47e)
                #15 0x00007fbf18a2a539 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a539)
                #16 0x00000000004d5a65 _start (/nix/store/y989a2bw7kpxdcr9ll09fyppkn7q81vj-glight-0.9.2/bin/.glight-wrapped + 0xd5a65)
```
