From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mullvad{,-vpn}: 2025.{6,3} -> 2025.7, openvpn-mullvad: 2.6.0 -> 2.6.8
Date: Sat, 05 Jul 2025 01:31:53 +0000
Message-ID: <422561.c3037619593@nixpkgs.nixlore.dev>
In-Reply-To: <422561@nixpkgs.nixlore.dev>
References: <422561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422561#issuecomment-3037619593
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting.

The Darwin builds for the CLI/daemon fail with:
```
stripping (with command strip and flags -S) in  /nix/store/vk1pz26dh4qv5fmz76xi59wzfs6b9cdl-mullvad-2025.7/lib /nix/store/vk1pz26dh4qv5fmz76xi59wzfs6b9cdl-mullvad-2025.7/bin
ERROR: noBrokenSymlinks: the symlink /nix/store/vk1pz26dh4qv5fmz76xi59wzfs6b9cdl-mullvad-2025.7/share/mullvad/libtalpid_openvpn_plugin.so points to a missing target: /nix/store/vk1pz26dh4qv5fmz76xi59wzfs6b9cdl-mullvad-2025.7/lib/libtalpid_openvpn_plugin.so
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>
```
and the GUI on Linux fails during the version check
```
mullvad-vpn> Did not find version 2025.7 in the output of the command /nix/store/jkgwwl58i7wpyw7h1w55iibw1xbs33l1-mullvad-vpn-2025.7/bin/mullvad-vpn --version
mullvad-vpn> [239:0705/005637.834593:FATAL:setuid_sandbox_host.cc(163)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that {{storeDir}}/share/mullvad/chrome-sandbox is owned by root and has mode 4755.
mullvad-vpn> [247:0705/005637.854348:ERROR:content_main_runner_impl.cc(473)] Failed to initialize cpuinfo
error: Cannot build '/nix/store/943dm0if5nasy221rf0j4b2piyylv9xx-mullvad-vpn-2025.7.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/jkgwwl58i7wpyw7h1w55iibw1xbs33l1-mullvad-vpn-2025.7
```
