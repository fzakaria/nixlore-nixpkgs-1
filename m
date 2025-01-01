From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia cdi container's glibc confilects with host glibc
Date: Wed, 01 Jan 2025 00:26:42 +0000
Message-ID: <338511.c2566770567@nixpkgs.nixlore.dev>
In-Reply-To: <338511@nixpkgs.nixlore.dev>
References: <338511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338511#issuecomment-2566770567
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ereslibre I think I may be running in to this in my k3s instance. 

After a bunch of debugging, The only thing I can  really seem to to ascertain is that I'm getting this:

```
runc create failed: unable to start container process: error during container init: error running hook #0: /nix/store/0lk3zfxkx4pkb205b87j5qy6mvaakda0-nvidia-container-toolkit-debug-1.17.3-tools/bin/nvidia-cdi-hook create-symlinks --link ../libnvidia-allocator.so.1::/nix/store/90afxf54jc7nwb4pp6sim9bpy2i8r2fz-nvidia-x11-565.77-6.6.68/lib/gbm/nvidia-drm_gbm.so failed: signal: illegal instruction (core dumped), stdout: , stderr:
```

I took a peek at the coredump with gdb but there really wasn't anything useful there. Also tried to get delve running but that didn't work either.


For now, I've actually found that CDI is working (for my purposes) without all the `nvidia-cdi-hook` commands that it adds to `/run/cdi/nvidia-container-toolkit.json`, so I've amended the CDI generation so that it simply skips over those.

Still, it would be nice if we could get to the bottom of this.

I guess I can't quite tell if the issue that is being mentioned here is the same as what I'm encountering either. Nothing is really making very much sense to me tbh.

I do have a few thoughts though:

* It seems like dynamic linking is obviously part of the problem here. Is there any way we could build the `nvidia-container-toolkit` binaries in a way that is totally statically linked?
* I don't really know too much about what exactly is going on with CDI. I'm assuming that hooks like:

```
      {
        "hookName": "createContainer",
        "path": "/nix/store/s7w7pd2bhck8nz0jhs4vxxmy7d8r69v5-nvidia-container-toolkit-1.17.3-tools/bin/nvidia-cdi-hook",
        "args": [
          "nvidia-cdi-hook",
          "update-ldcache",
          "--ldconfig-path",
          "/nix/store/1c6bmxrrhm8bd26ai2rjqld2yyjrxhds-glibc-2.40-36-bin/bin/ldconfig",
          "--folder",
          "/nix/store/nsndsk1vf8kj55hkbfhhp237ha3gmh6n-nvidia-x11-565.77-6.12.7/lib",
          "--folder",
          "/nix/store/nsndsk1vf8kj55hkbfhhp237ha3gmh6n-nvidia-x11-565.77-6.12.7/lib/vdpau"
        ]
      }
      ```
  Are executed INSIDE of the container?
  
  * I must be missing something obvious here, but the fact that  LD_LIBRARY_PATH=/lib:/lib64  FIXES things seems kind of backwards to me. Wouldn't we want nvidia-cdi-hook to use the same paths that ldd gives outside of the container? e.g.:
  
  ```
  ➜ ldd $(which nvidia-ctk)
        linux-vdso.so.1 (0x00007f4a77fad000)
        libdl.so.2 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libdl.so.2 (0x00007f4a77fa2000)
        libpthread.so.0 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libpthread.so.0 (0x00007f4a77f9d000)
        libresolv.so.2 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libresolv.so.2 (0x00007f4a77f8b000)
        libc.so.6 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libc.so.6 (0x00007f4a77c00000)
        /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/ld-linux-x86-64.so.2 => /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib64/ld-linux-x86-64.so.2 (0x00007f4a77faf000)
 ```
 
 * Have you looked much into what these commands are actually doing? It seems like some of them are just creating symlinks and changing permissions. Do you know why these actions really need custom go binaries?
