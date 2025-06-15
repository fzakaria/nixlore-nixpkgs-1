From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-grpc-java: init at 1.73.0
Date: Sun, 15 Jun 2025 14:03:09 +0000
Message-ID: <415329.rc2148076636@nixpkgs.nixlore.dev>
In-Reply-To: <415329.rc2148054814@nixpkgs.nixlore.dev>
References: <415329@nixpkgs.nixlore.dev> <415329.rc2148054814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415329#discussion_r2148076636
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-grpc-java/package.nix b/pkgs/by-name/pr/protoc-gen-grpc-java/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    description = "gRPC Java Codegen Plugin for Protobuf Compiler";
> +    longDescription = ''
> +      This generates the Java interfaces out of the service definition from a `.proto` file.
> +      It works with the Protobuf Compiler (`protoc`).

It does not (tested on a local project with `protoc` version 3 while the latest major one is 4). Neither does it link to it:

```
ldd result/bin/protoc-gen-grpc-java
        linux-vdso.so.1 (0x00007f92f56ee000)
        libpthread.so.0 => /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libpthread.so.0 (0x00007f92f56e3000)
        libstdc++.so.6 => /nix/store/7c0v0kbrrdc2cqgisi78jdqxn73n3401-gcc-14.2.1.20250322-lib/lib/libstdc++.so.6 (0x00007f92f5400000)
        libm.so.6 => /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libm.so.6 (0x00007f92f5317000)
        libc.so.6 => /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6 (0x00007f92f5000000)
        /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f92f56f0000)
        libgcc_s.so.1 => /nix/store/7c0v0kbrrdc2cqgisi78jdqxn73n3401-gcc-14.2.1.20250322-lib/lib/libgcc_s.so.1 (0x00007f92f56b5000)
```
