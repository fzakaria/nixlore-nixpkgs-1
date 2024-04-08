From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 24.0.3 -> 24.0.4
Date: Mon, 08 Apr 2024 14:09:58 +0000
Message-ID: <301941.c2042860279@nixpkgs.nixlore.dev>
In-Reply-To: <301941@nixpkgs.nixlore.dev>
References: <301941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301941#issuecomment-2042860279
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Smells like a cross-compilation issue:

```
FAILED: src/nouveau/vulkan/libvulkan_nouveau.so
aarch64-unknown-linux-gnu-g++  -o src/nouveau/vulkan/libvulkan_nouveau.so  -Wl,--as-needed -Wl,--no-undefined -shared -fPIC -Wl,-soname,libvulkan_nouveau.so -Wl,--whole-archive -Wl,--start-group src/nouveau/vulkan/li
bnvk.a -Wl,--no-whole-archive src/nouveau/codegen/libnouveau_codegen.a src/util/libmesa_util.a src/util/libmesa_util_sse41.a src/util/blake3/libblake3.a src/c11/impl/libmesa_util_c11.a src/nouveau/compiler/libnak.a s
rc/nouveau/compiler/libnak_rs.a src/nouveau/compiler/libbitview.rlib src/nouveau/compiler/libnak_bindings.rlib src/nouveau/compiler/libnak_ir_proc.so src/nouveau/headers/libnvidia_headers.a src/nouveau/nil/libnil.a s
rc/nouveau/winsys/libnouveau_ws.a src/compiler/nir/libnir.a src/compiler/libcompiler.a src/nouveau/mme/libnouveau_mme.a src/vulkan/util/libvulkan_util.a src/compiler/spirv/libvtn.a src/util/libxmlconfig.a -Wl,--build
-id=sha1 /nix/store/9nfcrqcdbw5cha7szxqvrmzk2y9g7q4q-libdrm-aarch64-unknown-linux-gnu-2.4.120/lib/libdrm.so /nix/store/a7hvyhcxd344chd2cqg794rxv924f2bm-zlib-aarch64-unknown-linux-gnu-1.3.1/lib/libz.so -pthread -lm /n
ix/store/1bji7jdxpppkb8z9jdjq06m304sf4cky-zstd-aarch64-unknown-linux-gnu-1.5.6/lib/libzstd.so /nix/store/9q7mzbnr25abgx61jn0ndmmsgj901qvm-libunwind-aarch64-unknown-linux-gnu-1.8.1/lib/libunwind.so /nix/store/dbf1yd4y
4q6c23jyyrr7j155f1rb39sl-libxcb-aarch64-unknown-linux-gnu-1.16/lib/libxcb.so /nix/store/5nm7lq996f2wf4b7y6py05lz462cng58-libX11-aarch64-unknown-linux-gnu-1.8.7/lib/libX11-xcb.so /nix/store/5nm7lq996f2wf4b7y6py05lz462
cng58-libX11-aarch64-unknown-linux-gnu-1.8.7/lib/libX11.so /nix/store/dbf1yd4y4q6c23jyyrr7j155f1rb39sl-libxcb-aarch64-unknown-linux-gnu-1.16/lib/libxcb-dri3.so /nix/store/dbf1yd4y4q6c23jyyrr7j155f1rb39sl-libxcb-aarch
64-unknown-linux-gnu-1.16/lib/libxcb-present.so /nix/store/dbf1yd4y4q6c23jyyrr7j155f1rb39sl-libxcb-aarch64-unknown-linux-gnu-1.16/lib/libxcb-xfixes.so /nix/store/dbf1yd4y4q6c23jyyrr7j155f1rb39sl-libxcb-aarch64-unknow
n-linux-gnu-1.16/lib/libxcb-sync.so /nix/store/dbf1yd4y4q6c23jyyrr7j155f1rb39sl-libxcb-aarch64-unknown-linux-gnu-1.16/lib/libxcb-randr.so /nix/store/dbf1yd4y4q6c23jyyrr7j155f1rb39sl-libxcb-aarch64-unknown-linux-gnu-1
.16/lib/libxcb-shm.so /nix/store/rwlghf6w2vxj0waf42v47lvx6rxlcr1c-libxshmfence-aarch64-unknown-linux-gnu-1.3.2/lib/libxshmfence.so /nix/store/ji5ggj7jxsxjp6746jln59p0845kwnzd-wayland-aarch64-unknown-linux-gnu-1.22.0/
lib/libwayland-client.so /nix/store/cgvhrfhkv4gdn42wk5kg1rxhl3bcgxv4-libXrandr-aarch64-unknown-linux-gnu-1.5.4/lib/libXrandr.so /nix/store/4xf6v9bq7cbrs3kddx2qrbr5zdrllgjk-systemd-minimal-libs-aarch64-unknown-linux-g
nu-255.4/lib/libudev.so /nix/store/9nfcrqcdbw5cha7szxqvrmzk2y9g7q4q-libdrm-aarch64-unknown-linux-gnu-2.4.120/lib/libdrm_nouveau.so /nix/store/9pxc9k5h5mdd68z8as26a849nrryppj9-expat-aarch64-unknown-linux-gnu-2.6.2/lib
/libexpat.so -Wl,--end-group
/nix/store/dxsbzkrfck5b8szzf2kr1cchf0v5l1wj-aarch64-unknown-linux-gnu-binutils-2.41/bin/aarch64-unknown-linux-gnu-ld: src/nouveau/compiler/libnak_ir_proc.so: error adding symbols: file in wrong format
collect2: error: ld returned 1 exit status
```
