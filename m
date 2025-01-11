From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] m4rie: 20200125 -> 20250103
Date: Sat, 11 Jan 2025 06:10:29 +0000
Message-ID: <370480.c2585112802@nixpkgs.nixlore.dev>
In-Reply-To: <370480@nixpkgs.nixlore.dev>
References: <370480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370480#issuecomment-2585112802
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like m4ri builds with whatever extensions exist on the build machine and then sticks the flags in the pkgconfig after presumably also compiling the shared lib with the same extensions.

/nix/store/9dksspcf8z81xg5bdv7m4ybmjr83hhm8-m4ri-20240729/lib/pkgconfig
/m4ri.pc
```
prefix=/nix/store/9dksspcf8z81xg5bdv7m4ybmjr83hhm8-m4ri-20240729
exec_prefix=${prefix}
libdir=${exec_prefix}/lib
includedir=${prefix}/include

Name: M4RI
Description: Dense linear algebra over GF(2).
Version: 20240729
Requires: 
Libs: -L${libdir} -lm4ri  -lm 
Cflags: -I${includedir}  -mmmx -msse -msse2 -msse3 -mssse3 -msse4.1 -msse4.2 -msse4a -msha -maes -mavx -mfma -mavx2 -mavx512f -mavx512cd -mavx512vl -mavx512bw -mavx512dq -mavx512ifma -mavx512vbmi  
```
however if I build `m4ri` locally it produces
```
prefix=/nix/store/664h9n4jrkkz0jpill8dwjgaxzwhyk4v-m4ri-20240729
exec_prefix=${prefix}
libdir=${exec_prefix}/lib
includedir=${prefix}/include

Name: M4RI
Description: Dense linear algebra over GF(2).
Version: 20240729
Requires: 
Libs: -L${libdir} -lm4ri  -lm 
Cflags: -I${includedir}  -mmmx -msse -msse2 -msse3 -mssse3 -msse4.1 -msse4.2 -msse4a -msha -maes -mavx -mfma -mavx2  
```
