From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] energyplus: init at 24.1.0
Date: Fri, 26 Apr 2024 13:32:42 +0000
Message-ID: <306971.c2079406414@nixpkgs.nixlore.dev>
In-Reply-To: <306971@nixpkgs.nixlore.dev>
References: <306971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306971#issuecomment-2079406414
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Solved
If the `fixupPhase` is enabled, we get the following errors btw
```
RPATH of binary /nix/store/20fgr0lmipjxh4p7k4q9ykbfxfhhpx7q-energyplus-24.1.0/bin/energyplus contains a forbidden reference to /build/
/nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 74: pop_var_context: head of shell_variables not a function context
/nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 1410: pop_var_context: head of shell_variables not a function context
/nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 1549: pop_var_context: head of shell_variables not a function context
```
I don't know what they mean yet and I'm still looking into them. Help is also appreciated.

---

Update: Ok the latter errors don't seem to be relevant following this answer here: https://discourse.nixos.org/t/bash-pop-var-context-head-of-shell-variables-not-a-function-context/26324/3. So I'll just focus on the first line reported here

---

Update: I found nothing really comparable except for open threads so I took a deeper look into the `RPATH` of the binary and it looks like it really includes a random reference to the build dir
```
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000001d (RUNPATH)            Library runpath: [/build/source/build/Products::/nix/store/df1h9w5pvgg64ljkja2vcq12a2adv0al-energyplus-24.1.0/lib:/nix/store/j6mwswpa6zqhdm1lm2lv9iix3arn774g-glibc-2.38-27/lib:/nix/store/giyri337jb6sa1qyff6qp771qfq10yhf-gcc-12.3.0-lib/lib]
 0x000000000000000c (INIT)               0x40b000
 0x000000000000000d (FINI)               0x422cf0
```
---

Update: I was able to resolve this manually on my machine by copying the binary from the store and running `patchelf --shrink-rpath energyplus` on it. But I couldn't incorporate this into the build process yet.

---

Update: Just found out that shrinking the RPATH is already a step in the fixupPhase and for some reason it removes the references to the libenergyplusapi.so, so I just decided to use `dontPatchELF` in the end.
