From: "Electrostasy" <Electrostasy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad: 2025.3 fails to build
Date: Mon, 03 Mar 2025 17:33:56 +0000
Message-ID: <385996.c2695098647@nixpkgs.nixlore.dev>
In-Reply-To: <385996@nixpkgs.nixlore.dev>
References: <385996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385996#issuecomment-2695098647
X-GitHub-Login: Electrostasy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The submodule `dist-assets/binaries` is checked out in `049d5d3bc0c86c29c20f2073460186a83c1d7094` which still contains the ref to apisocks5 and not the latest commit on main. Unfortunately I don't know how to force updates in git submodules in nix or why that old commit is being checked out when fetching submodules.

Interestingly, if I checkout tag 2025.4 manually, this is the output of `git submodule status --recursive`:
```
+14c3ea62ef5e51cfc0cac8c54042199660062d42 dist-assets/binaries (heads/main)
 0930a63252958f40bb0f9d09de86985c25cea039 dist-assets/binaries/libmnl (libmnl-1.0.4)
 7a1cdba29988e848e0c9f177515e1d03c6032da6 dist-assets/binaries/libnftnl (libnftnl-1.1.0)
 1bb416213c7038d0da9a6f5141c611f6dbcefedc dist-assets/binaries/libnl (libnl3_7_0)
 31157bc0b46e04227b8468d3e6915e4d0332777c dist-assets/binaries/openssl (openssl-3.0.8)
 b2b4d629f100eaee9f5942a106b1ccefe85b8808 dist-assets/binaries/openssl/gost-engine (v3.0.1)
 8a126e09547630ef900177625626b6156052f0ee dist-assets/binaries/openssl/gost-engine/libprov (8a126e0)
 aa9b4a2a64046afd2fab7cb49c346295874a5fb6 dist-assets/binaries/openssl/krb5 (krb5-1.20-beta1~78)
 c18d0567386414efa3caef7ed586c4ca75bf3a8b dist-assets/binaries/openssl/pyca-cryptography (38.0.4)
 2196000605e45d91097147c9c71f26b72af58003 dist-assets/binaries/openssl/wycheproof (2196000)
 2d9821971fb29fff7243b49292a74eedb4036236 dist-assets/binaries/openvpn (v2.6.8-mullvad)
 be187e4ff14299d48f1370bcd0acbead3799cbb9 dist-assets/binaries/openvpn-build (OpenVPN-2.6.0-I004-mullvad)
 b999466418dddb89721be5455f03bacd9b221b1d dist-assets/binaries/openvpn-build/src/openvpn (v2.6.0)
 828399526dfbc85f21970b11ef0bb0da34e04899 dist-assets/binaries/openvpn-build/src/openvpn-gui (OpenVPN-2.6.0-I005)
 d558a1b4afd52e2659d7d2b6783cb2eb11add926 dist-assets/binaries/openvpn-build/src/vcpkg (2022.02.02-2682-gd558a1b4af)
 a25b2cb566e7212bf9ca41572eb60e55201b172e dist-assets/binaries/win-split-tunnel (v1.2.4.0)
 31bc9569b7898330ea55c23bd18139149ecf6be1 dist-assets/binaries/wireguard-nt (0.10.1-mullvad-1.1.3)
+9695c343d3d79876543652197abd0850ab5b7a10 windows/libwfp (heads/master)
 93c388f3d725498e588bca860cf64599490b472c windows/windows-libraries (heads/master)
+0b750ea8445a378b6f314fa6135c889e9d171b19 wireguard-go-rs/libwg/wireguard-go (0.0.20230223-mullvad-0.1.5-6-g0b750ea)
```
The submodule `dist-assets/binaries` is checked out at `14c3ea62ef5e51cfc0cac8c54042199660062d42` which corresponds to https://github.com/mullvad/mullvadvpn-app-binaries/commit/14c3ea62ef5e51cfc0cac8c54042199660062d42. Indeed, cloning the repository manually does not pull in apisocks5. However, this still shows up in the build log:
```
Submodule path 'dist-assets/binaries': checked out '049d5d3bc0c86c29c20f2073460186a83c1d7094'
```
Even from the latest commit, with either `fetchFromGitHub` or `fetchgit`. So far I have tried, unsuccessfully, in the postFetch phase:
- disabling fetching of submodules, removing `dist-assets/binaries` in every way I can find (there are apparently multiple ways), then cloning/linking in the repo from Nix at the right revision, and finally updating the rest of the submodules manually
- disabling fetching of submodules, then checking out the right revision in `dist-assets/binaries`, and finally updating the rest of the submodules manually
- pointing `src` to my local checkout of mullvad's source, where it is seemingly clean of apisocks5, and building in impure mode

At this point I'm not skilled enough with git/Nix to know what's wrong and I feel like Nix is gaslighting me. I haven't found any refs to apisocks5 either. Doing the above manually seems to work, though. Is there maybe something I'm missing?

Edit: I do see the `049d5d3bc0c86c29c20f2073460186a83c1d7094` rev for `dist-assets/binaries` if I checkout `2025.3`, and it does try to clone apisocks5 here, but that still doesn't change the fact it also doesn't build with later commits/tags in Nix.
