From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vesktop: no audio sources in "screenshare"
Date: Tue, 23 Apr 2024 21:53:34 +0000
Message-ID: <306374.c2073530418@nixpkgs.nixlore.dev>
In-Reply-To: <306374@nixpkgs.nixlore.dev>
References: <306374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306374#issuecomment-2073530418
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmarx This looks related to https://github.com/NixOS/nixpkgs/pull/303590.

EDIT: I guess these will need special attention (patching):
```
❯ asar e /nix/store/0sgxryxnz9gvpv5dx0pvxps2vhs94kbc-vesktop-1.5.1/opt/Vesktop/resources/app.asar /tmp/vesktop-unpacked

❯ find /tmp/vesktop-unpacked -name "*.node"
./static/dist/venmic-arm64.node
./static/dist/venmic-x64.node
./node_modules/@vencord/venmic/prebuilds/venmic-addon-linux-x64/node-napi-v7.node
./node_modules/@vencord/venmic/prebuilds/venmic-addon-linux-arm64/node-napi-v7.node

❯ ldd /tmp/vesktop-unpacked/node_modules/@vencord/venmic/prebuilds/venmic-addon-linux-x64/node-napi-v7.node
	linux-vdso.so.1 (0x00007fff2c5d9000)
	libpipewire-0.3.so.0 => not found
	libpulse.so.0 => not found
	libstdc++.so.6 => not found
	libm.so.6 => /nix/store/35pq4hr29c3sl79lgfwgsvd9nwzyp4am-glibc-2.39-5/lib/libm.so.6 (0x00007f6e2d567000)
	libgcc_s.so.1 => /nix/store/nrwkk6ak3rgkrxbqhsscb01jpzmslf2r-xgcc-13.2.0-libgcc/lib/libgcc_s.so.1 (0x00007f6e2d542000)
	libc.so.6 => /nix/store/35pq4hr29c3sl79lgfwgsvd9nwzyp4am-glibc-2.39-5/lib/libc.so.6 (0x00007f6e2d353000)
	/nix/store/35pq4hr29c3sl79lgfwgsvd9nwzyp4am-glibc-2.39-5/lib64/ld-linux-x86-64.so.2 (0x00007f6e2d782000)
```
