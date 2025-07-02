From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libxml2: split to multiple versions, init libxml2_13, add patch for 5 CVEs
Date: Wed, 02 Jul 2025 12:57:25 +0000
Message-ID: <421740.c3027791483@nixpkgs.nixlore.dev>
In-Reply-To: <421740@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740#issuecomment-3027791483
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have any of the packages using the old version been tested with the new one, or is it just build errors from the changed soname? I know the ABI changed along with security fixes, but it seems it would be better to avoid the security issues and version proliferation if it ends up working in practice.

@emilazy The example for the vendored (`plex-desktop`) was tested with the new libxml2, it didn't work: https://github.com/NixOS/nixpkgs/pull/418546#issuecomment-2993062784

I just tested the example for the `overrideAttrs` packages (`ciscoPacketTracer8` and `ciscoPacketTracer7`) with the new `libxml2`, it suffers from the ABI breakage too:
```console
nixpkgs ❯ ./result/bin/packettracer8        
/nix/store/qf1jkmmnwxc9y8wafxk41vr06gkplpsd-ciscoPacketTracer8-unwrapped/opt/pt/bin/PacketTracer: /nix/store/qf1jkmmnwxc9y8wafxk41vr06gkplpsd-ciscoPacketTracer8-unwrapped/lib/libxml2.so.2: no version information available (required by /nix/store/qf1jkmmnwxc9y8wafxk41vr06gkplpsd-ciscoPacketTracer8-unwrapped/opt/pt/bin/libQt5WebEngineCore.so.5)
/nix/store/qf1jkmmnwxc9y8wafxk41vr06gkplpsd-ciscoPacketTracer8-unwrapped/opt/pt/bin/PacketTracer: /nix/store/qf1jkmmnwxc9y8wafxk41vr06gkplpsd-ciscoPacketTracer8-unwrapped/lib/libxml2.so.2: no version information available (required by /nix/store/qf1jkmmnwxc9y8wafxk41vr06gkplpsd-ciscoPacketTracer8-unwrapped/opt/pt/bin/libQt5WebEngineCore.so.5)
/nix/store/qf1jkmmnwxc9y8wafxk41vr06gkplpsd-ciscoPacketTracer8-unwrapped/opt/pt/bin/PacketTracer: /nix/store/qf1jkmmnwxc9y8wafxk41vr06gkplpsd-ciscoPacketTracer8-unwrapped/lib/libxml2.so.2: no version information available (required by /nix/store/qf1jkmmnwxc9y8wafxk41vr06gkplpsd-ciscoPacketTracer8-unwrapped/opt/pt/bin/libQt5WebEngineCore.so.5)
/nix/store/qf1jkmmnwxc9y8wafxk41vr06gkplpsd-ciscoPacketTracer8-unwrapped/opt/pt/bin/PacketTracer: /nix/store/qf1jkmmnwxc9y8wafxk41vr06gkplpsd-ciscoPacketTracer8-unwrapped/lib/libxml2.so.2: no version information available (required by /nix/store/qf1jkmmnwxc9y8wafxk41vr06gkplpsd-ciscoPacketTracer8-unwrapped/opt/pt/bin/libQt5WebEngineCore.so.5)
/nix/store/qf1jkmmnwxc9y8wafxk41vr06gkplpsd-ciscoPacketTracer8-unwrapped/opt/pt/bin/PacketTracer: /nix/store/qf1jkmmnwxc9y8wafxk41vr06gkplpsd-ciscoPacketTracer8-unwrapped/lib/libxml2.so.2: no version information available (required by /nix/store/qf1jkmmnwxc9y8wafxk41vr06gkplpsd-ciscoPacketTracer8-unwrapped/opt/pt/bin/libQt5WebEngineCore.so.5)
/nix/store/qf1jkmmnwxc9y8wafxk41vr06gkplpsd-ciscoPacketTracer8-unwrapped/opt/pt/bin/PacketTracer: symbol lookup error: /nix/store/qf1jkmmnwxc9y8wafxk41vr06gkplpsd-ciscoPacketTracer8-unwrapped/opt/pt/bin/libQt5WebEngineCore.so.5: undefined symbol: valuePush, version LIBXML2_2.4.30
```
