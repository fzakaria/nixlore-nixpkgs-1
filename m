From: "ionutnechita" <ionutnechita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libgallium-24.3.2.so not found in mesa-24.3.2 package
Date: Wed, 25 Dec 2024 11:47:54 +0000
Message-ID: <368105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368105
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I notice this today:
```
ls -laht /nix/store/77g7z4fy0psy2afj6gidkg9s3bn0jz81-mesa-24.3.2-drivers/lib/dri    
total 184K
dr-xr-xr-x 1 root root  564 ian  1  1970 .
dr-xr-xr-x 1 root root  888 ian  1  1970 ..
lrwxrwxrwx 1 root root   14 ian  1  1970 crocus_dri.so -> libdril_dri.so
lrwxrwxrwx 1 root root   14 ian  1  1970 d3d12_dri.so -> libdril_dri.so
lrwxrwxrwx 1 root root   78 ian  1  1970 d3d12_drv_video.so -> ../../../4ybvbd8rcj01m6v7m1aanswpnn3kqpvh-mesa-24.3.2/lib/libgallium-24.3.2.so
lrwxrwxrwx 1 root root   14 ian  1  1970 i915_dri.so -> libdril_dri.so
lrwxrwxrwx 1 root root   14 ian  1  1970 iris_dri.so -> libdril_dri.so
lrwxrwxrwx 1 root root   14 ian  1  1970 kms_swrast_dri.so -> libdril_dri.so
-r-xr-xr-x 1 root root 112K ian  1  1970 libdril_dri.so
lrwxrwxrwx 1 root root   14 ian  1  1970 nouveau_dri.so -> libdril_dri.so
lrwxrwxrwx 1 root root   78 ian  1  1970 nouveau_drv_video.so -> ../../../4ybvbd8rcj01m6v7m1aanswpnn3kqpvh-mesa-24.3.2/lib/libgallium-24.3.2.so
lrwxrwxrwx 1 root root   14 ian  1  1970 r300_dri.so -> libdril_dri.so
lrwxrwxrwx 1 root root   14 ian  1  1970 r600_dri.so -> libdril_dri.so
lrwxrwxrwx 1 root root   78 ian  1  1970 r600_drv_video.so -> ../../../4ybvbd8rcj01m6v7m1aanswpnn3kqpvh-mesa-24.3.2/lib/libgallium-24.3.2.so
lrwxrwxrwx 1 root root   14 ian  1  1970 radeonsi_dri.so -> libdril_dri.so
lrwxrwxrwx 1 root root   78 ian  1  1970 radeonsi_drv_video.so -> ../../../4ybvbd8rcj01m6v7m1aanswpnn3kqpvh-mesa-24.3.2/lib/libgallium-24.3.2.so
lrwxrwxrwx 1 root root   14 ian  1  1970 swrast_dri.so -> libdril_dri.so
lrwxrwxrwx 1 root root   14 ian  1  1970 virtio_gpu_dri.so -> libdril_dri.so
lrwxrwxrwx 1 root root   78 ian  1  1970 virtio_gpu_drv_video.so -> ../../../4ybvbd8rcj01m6v7m1aanswpnn3kqpvh-mesa-24.3.2/lib/libgallium-24.3.2.so
lrwxrwxrwx 1 root root   14 ian  1  1970 vmwgfx_dri.so -> libdril_dri.so
lrwxrwxrwx 1 root root   14 ian  1  1970 zink_dri.so -> libdril_dri.so
```

But the libgallium-24.3.2.so library does not exist in mesa-24.3.2 package.
And symlink is broken for: d3d12_drv_video.so, nouveau_drv_video.so, r600_drv_video.so, radeonsi_drv_video.so, virtio_gpu_drv_video.so.


```
ls /nix/store/4ybvbd8rcj01m6v7m1aanswpnn3kqpvh-mesa-24.3.2/lib                                                
libgbm.so  libgbm.so.1  libgbm.so.1.0.0
```

```
file /nix/store/4ybvbd8rcj01m6v7m1aanswpnn3kqpvh-mesa-24.3.2/lib/libgallium-24.3.2.so
/nix/store/4ybvbd8rcj01m6v7m1aanswpnn3kqpvh-mesa-24.3.2/lib/libgallium-24.3.2.so: cannot open `/nix/store/4ybvbd8rcj01m6v7m1aanswpnn3kqpvh-mesa-24.3.2/lib/libgallium-24.3.2.so' (No such file or directory)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368105
