From: "jess-sol" <jess-sol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncu (nsight_compute) fails in finding nsight-compute directory
Date: Thu, 26 Sep 2024 15:29:55 +0000
Message-ID: <288059.c2377297457@nixpkgs.nixlore.dev>
In-Reply-To: <288059@nixpkgs.nixlore.dev>
References: <288059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288059#issuecomment-2377297457
X-GitHub-Login: jess-sol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issues:
```
$ NIXPKGS_ALLOW_UNFREE=1 nix-shell -p '(import <nixpkgs-unstable> {}).cudaPackages.nsight_compute'
...
searching for dependencies of /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/extras/python/_ncu_report.so
    libgcc_s.so.1 -> found: /nix/store/yfd49ay99aa1a0jg80jsvnxbyl61fsh6-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/yfd49ay99aa1a0jg80jsvnxbyl61fsh6-gcc-13.2.0-libgcc/lib:$ORIGIN
auto-patchelf: 19 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libgstaudio-1.0.so.0 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x64/li
bQt6Multimedia.so.6
error: auto-patchelf could not satisfy dependency libgstvideo-1.0.so.0 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x64/libQt6Multimedia.so.6
error: auto-patchelf could not satisfy dependency libgstpbutils-1.0.so.0 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x64/
libQt6Multimedia.so.6
error: auto-patchelf could not satisfy dependency libgstallocators-1.0.so.0 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x
64/libQt6Multimedia.so.6
error: auto-patchelf could not satisfy dependency libgstapp-1.0.so.0 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x64/libQt6Multimedia.so.6
error: auto-patchelf could not satisfy dependency libgstbase-1.0.so.0 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x64/lib
Qt6Multimedia.so.6
error: auto-patchelf could not satisfy dependency libgstreamer-1.0.so.0 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x64/l
ibQt6Multimedia.so.6
error: auto-patchelf could not satisfy dependency libQt6WlShellIntegration.so.6 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x64/Plugins/wayland-shell-integration/libwl-shell-plugin.so
error: auto-patchelf could not satisfy dependency libtiff.so.5 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x64/Plugins/im
ageformats/libqtiff.so
warn: auto-patchelf ignoring missing libcuda.so.1 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/nvgpucs
error: auto-patchelf could not satisfy dependency libibumad.so.3 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/clx
error: auto-patchelf could not satisfy dependency libucp.so.0 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/clx
error: auto-patchelf could not satisfy dependency libuct.so.0 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/clx
error: auto-patchelf could not satisfy dependency libucs.so.0 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/clx
error: auto-patchelf could not satisfy dependency libucm.so.0 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/clx
error: auto-patchelf could not satisfy dependency libcom_err.so.2 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/libssl.so.10
error: auto-patchelf could not satisfy dependency libibmad.so.5 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/lib/providers/
libevents_switch_provider.so
error: auto-patchelf could not satisfy dependency libibumad.so.3 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/lib/providers
/libevents_switch_provider.so
error: auto-patchelf could not satisfy dependency libibverbs.so.1 wanted by /nix/store/w2ryjnsf2a6idf5xbdj67zp54p2g06fi-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/lib/providers/libevents_switch_provider.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```
```
$ NIXPKGS_ALLOW_UNFREE=1 nix-shell -p '(import <nixpkgs-unstable> {}).cudaPackages_11.nsight_compute'
(shell) $ ncu-ui
ERROR : nsight-compute directory is not found under /nix/store/bamknrlr9vrz5hh04cmq6v8f5bi9fjq2-nsight_compute-2022.3.0.22-bin/bin/../ or /opt/nvidia. Nsight Compute is not installed on your system.
```
nsight-systems seems broken as well:
```
$ NIXPKGS_ALLOW_UNFREE=1 nix-shell -p '(import <nixpkgs-unstable> {}).cudaPackages_11.nsight_systems'
error: auto-patchelf could not satisfy dependency libboost_regex.so.1.78.0 wanted by /nix/store/awjl9q0p6f8vn7qawjrmxpis2d47qvb9-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libProtobufComm.so
error: auto-patchelf could not satisfy dependency libboost_system.so.1.78.0 wanted by /nix/store/awjl9q0p6f8vn7qawjrmxpis2d47qvb9-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libProtobufComm.so
error: auto-patchelf could not satisfy dependency libboost_thread.so.1.78.0 wanted by /nix/store/awjl9q0p6f8vn7qawjrmxpis2d47qvb9-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libProtobufComm.so
error: auto-patchelf could not satisfy dependency libboost_timer.so.1.78.0 wanted by /nix/store/awjl9q0p6f8vn7qawjrmxpis2d47qvb9-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libProtobufComm.so
error: auto-patchelf could not satisfy dependency libboost_program_options.so.1.78.0 wanted by /nix/store/awjl9q0p6f8vn7qawjrmxpis2d47qvb9-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libProtobufComm.so
error: auto-patchelf could not satisfy dependency libboost_serialization.so.1.78.0 wanted by /nix/store/awjl9q0p6f8vn7qawjrmxpis2d47qvb9-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libProtobufComm.so
error: auto-patchelf could not satisfy dependency libboost_date_time.so.1.78.0 wanted by /nix/store/awjl9q0p6f8vn7qawjrmxpis2d47qvb9-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libTimelineUIUtils.so
error: auto-patchelf could not satisfy dependency libboost_system.so.1.78.0 wanted by /nix/store/awjl9q0p6f8vn7qawjrmxpis2d47qvb9-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libTimelineUIUtils.so
error: auto-patchelf could not satisfy dependency libboost_thread.so.1.78.0 wanted by /nix/store/awjl9q0p6f8vn7qawjrmxpis2d47qvb9-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libTimelineUIUtils.so
error: auto-patchelf could not satisfy dependency libboost_timer.so.1.78.0 wanted by /nix/store/awjl9q0p6f8vn7qawjrmxpis2d47qvb9-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libTimelineUIUtils.so
error: auto-patchelf could not satisfy dependency libcom_err.so.2 wanted by /nix/store/awjl9q0p6f8vn7qawjrmxpis2d47qvb9-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/target-linux-x64/CollectX/libssl.so.10
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```
I was able to get it working by applying the PR nixos/nixpkgs#291471, and adding the following packages to nsight_compute's buildInputs:
```
rdma-core
ucx
e2fsprogs
kdePackages.qtwayland
```
