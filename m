From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Wed, 06 Mar 2024 16:43:26 +0000
Message-ID: <290808.c1981311497@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1981311497
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further investigation (using the NIX_DEBUG env var) I found that apparently, the correct instructions are being given to  clang. However, it cannot find the proper xnu headers it needs for my current architecture (arm64).

```
+ echo 'extra flags after to /nix/store/3ijvz3w7ka2wfl3yk77r9c79c0fzb9j9-clang-16.0.6/bin/clang++:'                                                                           
extra flags after to /nix/store/3ijvz3w7ka2wfl3yk77r9c79c0fzb9j9-clang-16.0.6/bin/clang++:                                                                                    
+ printf '  %q\n' -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -B/nix/store/jy1rsx8kz6wd11kcj5pc8wvh344x1qfr-libSystem-11.0.0/lib/ -idirafter /nix/store/jy1rsx8kz6wd11kcj5pc8wvh344x
1qfr-libSystem-11.0.0/include -B/nix/store/panp8x4v0cn4zs406jfqcgv1g5sjga1r-clang-16.0.6-lib/lib -arch arm64 -resource-dir=/nix/store/k687y4hiraslz65qz8pli1wb5wmcabvn-clang-w
rapper-16.0.6/resource-root -B/nix/store/k687y4hiraslz65qz8pli1wb5wmcabvn-clang-wrapper-16.0.6/bin/ -frandom-seed=f43ap8n0j9 -isystem /nix/store/jg1l0kac2mrs9f2khyzzq5ra8mwa8
26j-zulu-ca-jdk-11.0.22/include -isystem /nix/store/vma6hzcw19fbpfjll4yk33k52pw5wn0x-Toolchains/XcodeDefault.xctoolchain/include -isystem /nix/store/flkpbg20pfzfa9f2lwzrzjl71
8i2ccw7-python3-3.11.7/include -isystem /nix/store/fr3lw42b0r8h9yv1p0zsfhvj5qkbplrg-cups-2.4.7-dev/include -isystem /nix/store/w37jkdzj6cwz0c6xawvp9bzsyqyqyibg-gmp-with-cxx-6
.3.0-dev/include -isystem /nix/store/44njikmaxxn4n4q8v5bxsj2v6ysq69qv-xnu-7195.50.7.100.1/include -iframework /nix/store/44njikmaxxn4n4q8v5bxsj2v6ysq69qv-xnu-7195.50.7.100.1/
Library/Frameworks -isystem /nix/store/ydfb1m5h1lcghpvs2hmv9686z008paij-libcxx-16.0.6-dev/include -isystem /nix/store/3g6shmh8g2chzywmyx6ls9i1rhz415ki-libcxxabi-16.0.6-dev/in
clude -isystem /nix/store/jp3f1d5scfknawlp5d7f6wy92mhq0p49-compiler-rt-libc-16.0.6-dev/include -iframework /nix/store/ns3i9j479s5fngbfakl546bb2bykwdza-apple-framework-CoreFou
ndation-11.0.0/Library/Frameworks -isystem /nix/store/aacafvhpd3zpr38fnijl652q1qyhgi3p-libobjc-11.0.0/include -isystem /nix/store/jg1l0kac2mrs9f2khyzzq5ra8mwa826j-zulu-ca-jdk
-11.0.22/include -isystem /nix/store/vma6hzcw19fbpfjll4yk33k52pw5wn0x-Toolchains/XcodeDefault.xctoolchain/include -isystem /nix/store/flkpbg20pfzfa9f2lwzrzjl718i2ccw7-python3
-3.11.7/include -isystem /nix/store/fr3lw42b0r8h9yv1p0zsfhvj5qkbplrg-cups-2.4.7-dev/include -isystem /nix/store/w37jkdzj6cwz0c6xawvp9bzsyqyqyibg-gmp-with-cxx-6.3.0-dev/includ
e -isystem /nix/store/44njikmaxxn4n4q8v5bxsj2v6ysq69qv-xnu-7195.50.7.100.1/include -iframework /nix/store/44njikmaxxn4n4q8v5bxsj2v6ysq69qv-xnu-7195.50.7.100.1/Library/Framewo
rks -isystem /nix/store/ydfb1m5h1lcghpvs2hmv9686z008paij-libcxx-16.0.6-dev/include -isystem /nix/store/3g6shmh8g2chzywmyx6ls9i1rhz415ki-libcxxabi-16.0.6-dev/include -isystem 
/nix/store/jp3f1d5scfknawlp5d7f6wy92mhq0p49-compiler-rt-libc-16.0.6-dev/include -iframework /nix/store/ns3i9j479s5fngbfakl546bb2bykwdza-apple-framework-CoreFoundation-11.0.0/
Library/Frameworks -isystem /nix/store/aacafvhpd3zpr38fnijl652q1qyhgi3p-libobjc-11.0.0/include -isystem /nix/store/ydfb1m5h1lcghpvs2hmv9686z008paij-libcxx-16.0.6-dev/include/
c++/v1 -isystem /nix/store/3g6shmh8g2chzywmyx6ls9i1rhz415ki-libcxxabi-16.0.6-dev/include/c++/v1 
```

And when I forced that to happen using:
```
env.NIX_CFLAGS_COMPILE="-I${darwin.xnu}/Library/Frameworks/Kernel.framework/Versions/A/Headers"
```

that messed up the order of the imports, triggering this code https://reviews.llvm.org/D131441
