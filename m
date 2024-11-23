From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Internal compiler error (Segmentation fault) in GCC when building z3, qtwebengine
Date: Sat, 23 Nov 2024 11:43:55 +0000
Message-ID: <355935.c2495451248@nixpkgs.nixlore.dev>
In-Reply-To: <355935@nixpkgs.nixlore.dev>
References: <355935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355935#issuecomment-2495451248
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just got the error again for openjdk23-headless. This time I was using GCC 14
```
=== Output from failing command(s) repeated here ===
* For target hotspot_variant-server_libjvm_objs_jvmciCompilerToVMInit.o:
during GIMPLE pass: ealias
/build/source/src/hotspot/share/jvmci/jvmciCompilerToVMInit.cpp: In static member function ‘static JVMCIObjectArray CompilerToVM::initialize_intrinsics(JVMCIEnv*)’:
/build/source/src/hotspot/share/jvmci/jvmciCompilerToVMInit.cpp:512:1: internal compiler error: Segmentation fault
  512 | }
      | ^
0x20db3f4 diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char const*, __va_list_tag (*) [1], diagnostic_t)
        ???:0
0x20dbc29 internal_error(char const*, ...)
        ???:0
0xf7580f crash_signal(int)
        ???:0
0x11897b2 unify_nodes(constraint_graph*, unsigned int, unsigned int, bool)
        ???:0
0x1189b80 find_equivalent_node(constraint_graph*, unsigned int, unsigned int)
        ???:0
   ... (rest of output omitted)

* All command lines available in /build/source/build/linux-x86_64-server-release/make-support/failure-logs.
```
