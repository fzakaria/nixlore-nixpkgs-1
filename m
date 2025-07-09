From: "aleloi" <aleloi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_compute: Could not find required target platform directory
Date: Wed, 09 Jul 2025 16:04:14 +0000
Message-ID: <423609.c3053207370@nixpkgs.nixlore.dev>
In-Reply-To: <423609@nixpkgs.nixlore.dev>
References: <423609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423609#issuecomment-3053207370
X-GitHub-Login: aleloi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that adding an overlay to nsight_compute with "ln -s $out/sections $out/bin/sections" fixed the ncu issue for me. It went from not starting with a bogus error message

```
[alex@nixos:~/shallenge]$ sudo ncu ./zig-out/bin/shallenge
[sudo] password for alex:
==WARNING== Could not deploy stock section files to "/home/alex/Documents/NVIDIA Nsight Compute/2025.1.1/Sections".
Set the HOME environment variable to a writable directory.
==WARNING== Using "/nix/store/jy8y8ka4xfhbrci7fcnfvxawbfsjdfqd-nsight_compute-2025.1.1.2/bin/target/linux-desktop-glibc_2_11_3-x64/../../sections" instead.
==WARNING== See https://docs.nvidia.com/nsight-compute/ProfilingGuide/index.html#faq.
==WARNING== Failed to add default section search path /nix/store/jy8y8ka4xfhbrci7fcnfvxawbfsjdfqd-nsight_compute-2025.1.1.2/bin/target/linux-desktop-glibc_2_11_3-x64/../../sections.
==ERROR== Failed to add rules search path /nix/store/jy8y8ka4xfhbrci7fcnfvxawbfsjdfqd-nsight_compute-2025.1.1.2/bin/target/linux-desktop-glibc_2_11_3-x64/../../sections.
```
to actually profiling:
```
[alex@nixos:~/shallenge]$ sudo ncu ./zig-out/bin/shallenge
[sudo] password for alex:
==PROF== Connected to process 1295051 (/home/alex/shallenge/zig-out/bin/shallenge)
==PROF== Profiling "shallenge" - 0: 0%..
==WARNING== Launching the workload is taking more time than expected. If this continues to hang, terminate the profile and re-try by profiling the range of all related launches using '--replay-mode range'. See https://docs.nvidia.com/nsight-compute/ProfilingGuide/index.html#replay for more details.
..50%....100% - 8 passes
```

will check whether ncu-ui also works after adding a symlink
