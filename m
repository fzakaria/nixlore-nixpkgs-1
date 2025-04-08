From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: does not work with datacenter driver
Date: Tue, 08 Apr 2025 16:15:14 +0000
Message-ID: <397065.c2786981915@nixpkgs.nixlore.dev>
In-Reply-To: <397065@nixpkgs.nixlore.dev>
References: <397065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397065#issuecomment-2786981915
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure:

```
$ nix-shell -p nvidia-container-toolkit

$ sudo nvidia-ctk cdi generate
INFO[0000] Auto-detected mode as "nvml"                 
ERRO[0000] failed to generate CDI spec: failed to create device CDI specs: failed to initialize NVML: ERROR_LIBRARY_NOT_FOUND 

$ sudo nvidia-ctk --debug cdi generate 
DEBU[0000] Locating NVIDIA Container Toolkit CLI as nvidia-ctk 
DEBU[0000] Locating "nvidia-ctk" in [/nix/store/cvlbhhrvzfkjl2hrrzhq3vr5gzan1r60-bash-interactive-5.2p37/bin /nix/store/nk427kbyf9l6fpfdxb8hmrq2nlkl8nfl-patchelf-0.15.0/bin /nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin /nix/store/2agih0y5ns3sgbviw2xhivdgg59b41g9-gcc-14-20241116/bin /nix/store/nq61v7a601gjndijq5nndprkzpwz4q9g-glibc-2.40-66-bin/bin /nix/store/yh6qg1nsi5h2xblcr67030pz58fsaxx3-coreutils-9.6/bin /nix/store/r8gajll0yb0c08hd734lyj3jmqav3p9a-binutils-wrapper-2.43.1/bin /nix/store/s40y31bdn82sj6daaxid1bn3p7la03lv-binutils-2.43.1/bin /nix/store/kkscw46l1fxgz66f9lk4qff7nqlkj451-container-toolkit-container-toolkit-1.15.0-rc.3/bin /nix/store/xq5f95pp297afc2xjgrmhmf9w631qp7m-findutils-4.10.0/bin /nix/store/wj1c3gsiajabnq50ifxqnlv60i5rhqj7-diffutils-3.10/bin /nix/store/xhql0ilzbiqwnmz4z8y0phk611wynxf2-gnused-4.9/bin /nix/store/40yifhx34v4g4llrdn3v2ag8w02j10fv-gnugrep-3.11/bin /nix/store/r66s4mjwqi7zkqqyry5yhhv0wm5rw96a-gawk-5.3.1/bin /nix/store/hfkclq54gppdb9fshnkwfdph1safyvli-gnutar-1.35/bin /nix/store/4q2sv4sqb7y8y4pp3n9bf2aabmgqmwmy-gzip-1.13/bin /nix/store/pcf18502sz0b25qya2lzm5f7wy0pd7a6-bzip2-1.0.8-bin/bin /nix/store/zzgldw3dwyhzn7sw9cyq7d7k57h0yx46-gnumake-4.4.1/bin /nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin /nix/store/lf3ln60nya8xmkymabap9i7gqj60k9py-patch-2.7.6/bin /nix/store/f246qzchy7zy00z1f42dqz9jiwcf5n7f-xz-5.6.4-bin/bin /nix/store/hyp4b779nh5y4m48zvvhd4y3z1gm8hd5-file-5.46/bin /run/wrappers/bin /home/admin/.nix-profile/bin /nix/profile/bin /home/admin/.local/state/nix/profile/bin /etc/profiles/per-user/admin/bin /nix/var/nix/profiles/default/bin /run/current-system/sw/bin /usr/local/sbin /usr/local/bin /usr/sbin /usr/bin /sbin /bin] 
DEBU[0000] Checking candidate '/nix/store/kkscw46l1fxgz66f9lk4qff7nqlkj451-container-toolkit-container-toolkit-1.15.0-rc.3/bin/nvidia-ctk' 
DEBU[0000] Found 1 candidates; ignoring further candidates 
DEBU[0000] Found nvidia-ctk candidates: [/nix/store/kkscw46l1fxgz66f9lk4qff7nqlkj451-container-toolkit-container-toolkit-1.15.0-rc.3/bin/nvidia-ctk] 
DEBU[0000] Using NVIDIA Container Toolkit CLI path nvidia-ctk 
DEBU[0000] Is WSL-based system? false: could not load DXCore library: libdxcore.so: cannot open shared object file: No such file or directory 
DEBU[0000] Is NVML-based system? false: could not load NVML library: libnvidia-ml.so.1: cannot open shared object file: No such file or directory 
DEBU[0000] Is Tegra-based system? false: /sys/devices/soc0/family file not found 
INFO[0000] Auto-detected mode as "nvml"                 
ERRO[0000] failed to generate CDI spec: failed to create device CDI specs: failed to initialize NVML: ERROR_LIBRARY_NOT_FOUND
```
