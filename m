From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ciscoPacketTracer8
Date: Sat, 21 Jun 2025 09:19:40 +0000
Message-ID: <418660.c2993480751@nixpkgs.nixlore.dev>
In-Reply-To: <418660@nixpkgs.nixlore.dev>
References: <418660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418660#issuecomment-2993480751
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new libxml2 version doesn't have symbols. Running with a workaround gives this output:
```console
/nix/store/7g1xfzbvi2i93lcrc11sacghg6qlkyw9-ciscoPacketTracer8-unwrapped/opt/pt/bin/PacketTracer: /nix/store/7g1xfzbvi2i93lcrc11sacghg6qlkyw9-ciscoPacketTracer8-unwrapped/lib/libxml2.so.2: no version information available (required by /nix/store/7g1xfzbvi2i93lcrc11sacghg6qlkyw9-ciscoPacketTracer8-unwrapped/opt/pt/bin/libQt5WebEngineCore.so.5)
/nix/store/7g1xfzbvi2i93lcrc11sacghg6qlkyw9-ciscoPacketTracer8-unwrapped/opt/pt/bin/PacketTracer: /nix/store/7g1xfzbvi2i93lcrc11sacghg6qlkyw9-ciscoPacketTracer8-unwrapped/lib/libxml2.so.2: no version information available (required by /nix/store/7g1xfzbvi2i93lcrc11sacghg6qlkyw9-ciscoPacketTracer8-unwrapped/opt/pt/bin/libQt5WebEngineCore.so.5)
/nix/store/7g1xfzbvi2i93lcrc11sacghg6qlkyw9-ciscoPacketTracer8-unwrapped/opt/pt/bin/PacketTracer: /nix/store/7g1xfzbvi2i93lcrc11sacghg6qlkyw9-ciscoPacketTracer8-unwrapped/lib/libxml2.so.2: no version information available (required by /nix/store/7g1xfzbvi2i93lcrc11sacghg6qlkyw9-ciscoPacketTracer8-unwrapped/opt/pt/bin/libQt5WebEngineCore.so.5)
/nix/store/7g1xfzbvi2i93lcrc11sacghg6qlkyw9-ciscoPacketTracer8-unwrapped/opt/pt/bin/PacketTracer: /nix/store/7g1xfzbvi2i93lcrc11sacghg6qlkyw9-ciscoPacketTracer8-unwrapped/lib/libxml2.so.2: no version information available (required by /nix/store/7g1xfzbvi2i93lcrc11sacghg6qlkyw9-ciscoPacketTracer8-unwrapped/opt/pt/bin/libQt5WebEngineCore.so.5)
/nix/store/7g1xfzbvi2i93lcrc11sacghg6qlkyw9-ciscoPacketTracer8-unwrapped/opt/pt/bin/PacketTracer: /nix/store/7g1xfzbvi2i93lcrc11sacghg6qlkyw9-ciscoPacketTracer8-unwrapped/lib/libxml2.so.2: no version information available (required by /nix/store/7g1xfzbvi2i93lcrc11sacghg6qlkyw9-ciscoPacketTracer8-unwrapped/opt/pt/bin/libQt5WebEngineCore.so.5)
/nix/store/7g1xfzbvi2i93lcrc11sacghg6qlkyw9-ciscoPacketTracer8-unwrapped/opt/pt/bin/PacketTracer: symbol lookup error: /nix/store/7g1xfzbvi2i93lcrc11sacghg6qlkyw9-ciscoPacketTracer8-unwrapped/opt/pt/bin/libQt5WebEngineCore.so.5: undefined symbol: valuePush, version LIBXML2_2.4.30
```

So probably need to build with an older libxml2 that has symbols.
Edit: Likely commit is https://gitlab.gnome.org/GNOME/libxml2/-/commit/d9ea76505dff800d89b430b5231f508bf4128c72
