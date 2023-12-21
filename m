From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rutabaga-gfx-ffi: init at 2023-12-20
Date: Thu, 21 Dec 2023 13:34:19 +0000
Message-ID: <275820.patch.00caf7cc3104@nixpkgs.nixlore.dev>
In-Reply-To: <275820@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820/commits/00caf7cc31040b45305f38b6f6a7dfed5391a23b
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-t-clone-wayland-memfd-file-descript.patch |  68 ++++++
 ...er-ugly-workaround-to-get-private-ke.patch |  75 +++++++
 ...-stale-cross-domain-keymap-resources.patch | 204 ++++++++++++++++++
 pkgs/by-name/ru/rutabaga-gfx-ffi/package.nix  |  48 +++++
 4 files changed, 395 insertions(+)
 create mode 100644 pkgs/by-name/ru/rutabaga-gfx-ffi/0001-rutabaga_gfx-don-t-clone-wayland-memfd-file-descript.patch
 create mode 100644 pkgs/by-name/ru/rutabaga-gfx-ffi/0002-rutabaga_gfx-super-ugly-workaround-to-get-private-ke.patch
 create mode 100644 pkgs/by-name/ru/rutabaga-gfx-ffi/0003-rutabaga_gfx-fix-stale-cross-domain-keymap-resources.patch
 create mode 100644 pkgs/by-name/ru/rutabaga-gfx-ffi/package.nix

diff --git a/pkgs/by-name/ru/rutabaga-gfx-ffi/0001-rutabaga_gfx-don-t-clone-wayland-memfd-file-descript.patch b/pkgs/by-name/ru/rutabaga-gfx-ffi/0001-rutabaga_gfx-don-t-clone-wayland-memfd-file-descript.patch
new file mode 100644
index 000000000000..764cc0415756
--- /dev/null
+++ b/pkgs/by-name/ru/rutabaga-gfx-ffi/0001-rutabaga_gfx-don-t-clone-wayland-memfd-file-descript.patch
@@ -0,0 +1,68 @@
+From 4cbcc9a9dab2a88d864e19000fdffd7623540002 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
+Date: Thu, 7 Dec 2023 17:09:28 +0100
+Subject: [PATCH 1/3] rutabaga_gfx: don't clone wayland memfd file descriptor
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+After cloning these file descriptor mmap will fail on the new file descriptor.
+This results in mmap errors.
+
+Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
+---
+ rutabaga_gfx/src/rutabaga_core.rs                        | 3 +--
+ rutabaga_gfx/src/rutabaga_os/memory_mapping.rs           | 2 +-
+ rutabaga_gfx/src/rutabaga_os/sys/linux/memory_mapping.rs | 2 +-
+ 3 files changed, 3 insertions(+), 4 deletions(-)
+
+diff --git a/rutabaga_gfx/src/rutabaga_core.rs b/rutabaga_gfx/src/rutabaga_core.rs
+index 740f840fd..8361ec067 100644
+--- a/rutabaga_gfx/src/rutabaga_core.rs
++++ b/rutabaga_gfx/src/rutabaga_core.rs
+@@ -757,7 +757,6 @@ pub fn map(&mut self, resource_id: u32) -> RutabagaResult<RutabagaMapping> {
+                         ));
+                     }
+ 
+-                    let clone = handle.try_clone()?;
+                     let resource_size: usize = resource.size.try_into()?;
+                     let map_info = resource
+                         .map_info
+@@ -765,7 +764,7 @@ pub fn map(&mut self, resource_id: u32) -> RutabagaResult<RutabagaMapping> {
+ 
+                     // Creating the mapping closes the cloned descriptor.
+                     let mapping = MemoryMapping::from_safe_descriptor(
+-                        clone.os_handle,
++                        &handle.os_handle,
+                         resource_size,
+                         map_info,
+                     )?;
+diff --git a/rutabaga_gfx/src/rutabaga_os/memory_mapping.rs b/rutabaga_gfx/src/rutabaga_os/memory_mapping.rs
+index d15fe81bd..885c6c9d8 100644
+--- a/rutabaga_gfx/src/rutabaga_os/memory_mapping.rs
++++ b/rutabaga_gfx/src/rutabaga_os/memory_mapping.rs
+@@ -13,7 +13,7 @@ pub struct MemoryMapping {
+ 
+ impl MemoryMapping {
+     pub fn from_safe_descriptor(
+-        descriptor: SafeDescriptor,
++        descriptor: &SafeDescriptor,
+         size: usize,
+         map_info: u32,
+     ) -> RutabagaResult<MemoryMapping> {
+diff --git a/rutabaga_gfx/src/rutabaga_os/sys/linux/memory_mapping.rs b/rutabaga_gfx/src/rutabaga_os/sys/linux/memory_mapping.rs
+index 7eeb33f40..6d9f19124 100644
+--- a/rutabaga_gfx/src/rutabaga_os/sys/linux/memory_mapping.rs
++++ b/rutabaga_gfx/src/rutabaga_os/sys/linux/memory_mapping.rs
+@@ -39,7 +39,7 @@ fn drop(&mut self) {
+ 
+ impl MemoryMapping {
+     pub fn from_safe_descriptor(
+-        descriptor: SafeDescriptor,
++        descriptor: &SafeDescriptor,
+         size: usize,
+         map_info: u32,
+     ) -> RutabagaResult<MemoryMapping> {
+-- 
+2.42.0
+
diff --git a/pkgs/by-name/ru/rutabaga-gfx-ffi/0002-rutabaga_gfx-super-ugly-workaround-to-get-private-ke.patch b/pkgs/by-name/ru/rutabaga-gfx-ffi/0002-rutabaga_gfx-super-ugly-workaround-to-get-private-ke.patch
new file mode 100644
index 000000000000..408127a6979f
--- /dev/null
+++ b/pkgs/by-name/ru/rutabaga-gfx-ffi/0002-rutabaga_gfx-super-ugly-workaround-to-get-private-ke.patch
@@ -0,0 +1,75 @@
+From cfeedccee6c6e7c309369b5dc37b6525aac859b6 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
+Date: Thu, 7 Dec 2023 18:45:37 +0100
+Subject: [PATCH 2/3] rutabaga_gfx: super ugly workaround to get private
+ keyboard resources forwarded
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
+---
+ .../rutabaga_os/sys/linux/memory_mapping.rs   | 34 +++++++++++++++++--
+ 1 file changed, 32 insertions(+), 2 deletions(-)
+
+diff --git a/rutabaga_gfx/src/rutabaga_os/sys/linux/memory_mapping.rs b/rutabaga_gfx/src/rutabaga_os/sys/linux/memory_mapping.rs
+index 6d9f19124..afd8771c8 100644
+--- a/rutabaga_gfx/src/rutabaga_os/sys/linux/memory_mapping.rs
++++ b/rutabaga_gfx/src/rutabaga_os/sys/linux/memory_mapping.rs
+@@ -9,6 +9,7 @@
+ use nix::sys::mman::munmap;
+ use nix::sys::mman::MapFlags;
+ use nix::sys::mman::ProtFlags;
++use nix::errno::Errno;
+ 
+ use crate::rutabaga_os::descriptor::SafeDescriptor;
+ use crate::rutabaga_utils::RutabagaError;
+@@ -55,14 +56,43 @@ pub fn from_safe_descriptor(
+             // TODO(b/315870313): Add safety comment
+             #[allow(clippy::undocumented_unsafe_blocks)]
+             let addr = unsafe {
+-                mmap(
++                let mut res = mmap(
+                     None,
+                     non_zero_size,
+                     prot,
+                     MapFlags::MAP_SHARED,
+                     Some(descriptor),
+                     0,
+-                )?
++                );
++                if let Err(Errno::EPERM) = res {
++                    if prot == ProtFlags::PROT_READ {
++                        let tmp = mmap(
++                            None,
++                            non_zero_size,
++                            ProtFlags::PROT_READ,
++                            MapFlags::MAP_PRIVATE,
++                            Some(descriptor),
++                            0)?;
++
++                        let addr = libc::mmap(
++                            std::ptr::null_mut(),
++                            non_zero_size.into(),
++                            libc::PROT_READ|libc::PROT_WRITE,
++                            libc::MAP_SHARED | libc::MAP_ANONYMOUS,
++                            -1,
++                            0);
++
++                        if addr == libc::MAP_FAILED {
++                            munmap(tmp, non_zero_size.into()).unwrap();
++                            return Err(RutabagaError::SpecViolation("failed to mmap"));
++                        } else {
++                            std::ptr::copy_nonoverlapping(tmp, addr, non_zero_size.into());
++                            munmap(tmp, non_zero_size.into()).unwrap();
++                            res = Ok(addr);
++                        }
++                    }
++                }
++                res?
+             };
+             Ok(MemoryMapping { addr, size })
+         } else {
+-- 
+2.42.0
+
diff --git a/pkgs/by-name/ru/rutabaga-gfx-ffi/0003-rutabaga_gfx-fix-stale-cross-domain-keymap-resources.patch b/pkgs/by-name/ru/rutabaga-gfx-ffi/0003-rutabaga_gfx-fix-stale-cross-domain-keymap-resources.patch
new file mode 100644
index 000000000000..b7a1246472c8
--- /dev/null
+++ b/pkgs/by-name/ru/rutabaga-gfx-ffi/0003-rutabaga_gfx-fix-stale-cross-domain-keymap-resources.patch
@@ -0,0 +1,204 @@
+From 83d8aa249fb4cd221aa7dbb75403553d5c96e04b Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
+Date: Thu, 14 Dec 2023 14:54:51 +0100
+Subject: [PATCH 3/3] rutabaga_gfx: fix stale cross-domain keymap resources
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+when running vulkaninfo and other apps it seems that this resource
+is requested multiple times and it fails after the first time.
+After this patch vulkaninfo no longer produces any qemu errors.
+
+Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
+---
+ rutabaga_gfx/src/cross_domain/mod.rs | 155 ++++++++++++---------------
+ 1 file changed, 68 insertions(+), 87 deletions(-)
+
+diff --git a/rutabaga_gfx/src/cross_domain/mod.rs b/rutabaga_gfx/src/cross_domain/mod.rs
+index 260c1b6b7..2a1fb00e3 100644
+--- a/rutabaga_gfx/src/cross_domain/mod.rs
++++ b/rutabaga_gfx/src/cross_domain/mod.rs
+@@ -69,7 +69,7 @@ pub enum CrossDomainToken {
+ 
+ pub(crate) enum CrossDomainItem {
+     ImageRequirements(ImageMemoryRequirements),
+-    WaylandKeymap(SafeDescriptor),
++    WaylandKeymap(Arc<RutabagaHandle>),
+     #[allow(dead_code)] // `WaylandReadPipe` is never constructed on Windows.
+     WaylandReadPipe(File),
+     WaylandWritePipe(File),
+@@ -340,7 +340,10 @@ fn handle_fence(
+                             *identifier = match *identifier_type {
+                                 CROSS_DOMAIN_ID_TYPE_VIRTGPU_BLOB => add_item(
+                                     &self.item_state,
+-                                    CrossDomainItem::WaylandKeymap(file.into()),
++                                    CrossDomainItem::WaylandKeymap(Arc::new(RutabagaHandle {
++                                        os_handle: file.into(),
++                                        handle_type: RUTABAGA_MEM_HANDLE_TYPE_SHM,
++                                    })),
+                                 ),
+                                 CROSS_DOMAIN_ID_TYPE_WRITE_PIPE => add_item(
+                                     &self.item_state,
+@@ -670,95 +673,73 @@ fn context_create_blob(
+     ) -> RutabagaResult<RutabagaResource> {
+         let item_id = resource_create_blob.blob_id as u32;
+ 
+-        // We don't want to remove requirements blobs, since they can be used for subsequent
+-        // allocations.  We do want to remove Wayland keymaps, since they are mapped the guest
+-        // and then never used again.  The current protocol encodes this as divisiblity by 2.
+-        if item_id % 2 == 0 {
+-            let items = self.item_state.lock().unwrap();
+-            let item = items
+-                .table
+-                .get(&item_id)
+-                .ok_or(RutabagaError::InvalidCrossDomainItemId)?;
+-
+-            match item {
+-                CrossDomainItem::ImageRequirements(reqs) => {
+-                    if reqs.size != resource_create_blob.size {
+-                        return Err(RutabagaError::SpecViolation("blob size mismatch"));
+-                    }
+-
+-                    // Strictly speaking, it's against the virtio-gpu spec to allocate memory in the context
+-                    // create blob function, which says "the actual allocation is done via
+-                    // VIRTIO_GPU_CMD_SUBMIT_3D."  However, atomic resource creation is easiest for the
+-                    // cross-domain use case, so whatever.
+-                    let hnd = match handle_opt {
+-                        Some(handle) => handle,
+-                        None => self.gralloc.lock().unwrap().allocate_memory(*reqs)?,
+-                    };
+-
+-                    let info_3d = Resource3DInfo {
+-                        width: reqs.info.width,
+-                        height: reqs.info.height,
+-                        drm_fourcc: reqs.info.drm_format.into(),
+-                        strides: reqs.strides,
+-                        offsets: reqs.offsets,
+-                        modifier: reqs.modifier,
+-                        guest_cpu_mappable: (resource_create_blob.blob_flags
+-                            & RUTABAGA_BLOB_FLAG_USE_MAPPABLE)
+-                            != 0,
+-                    };
++        let items = self.item_state.lock().unwrap();
++        let item = items
++            .table
++            .get(&item_id)
++            .ok_or(RutabagaError::InvalidCrossDomainItemId)?;
+ 
+-                    Ok(RutabagaResource {
+-                        resource_id,
+-                        handle: Some(Arc::new(hnd)),
+-                        blob: true,
+-                        blob_mem: resource_create_blob.blob_mem,
+-                        blob_flags: resource_create_blob.blob_flags,
+-                        map_info: Some(reqs.map_info | RUTABAGA_MAP_ACCESS_RW),
+-                        info_2d: None,
+-                        info_3d: Some(info_3d),
+-                        vulkan_info: reqs.vulkan_info,
+-                        backing_iovecs: None,
+-                        component_mask: 1 << (RutabagaComponentType::CrossDomain as u8),
+-                        size: resource_create_blob.size,
+-                        mapping: None,
+-                    })
+-                }
+-                _ => Err(RutabagaError::InvalidCrossDomainItemType),
++        match item {
++            CrossDomainItem::WaylandKeymap(handle) => {
++                Ok(RutabagaResource {
++                    resource_id,
++                    handle: Some(Arc::clone(handle)),
++                    blob: true,
++                    blob_mem: resource_create_blob.blob_mem,
++                    blob_flags: resource_create_blob.blob_flags,
++                    map_info: Some(RUTABAGA_MAP_CACHE_CACHED | RUTABAGA_MAP_ACCESS_READ),
++                    info_2d: None,
++                    info_3d: None,
++                    vulkan_info: None,
++                    backing_iovecs: None,
++                    component_mask: 1 << (RutabagaComponentType::CrossDomain as u8),
++                    size: resource_create_blob.size,
++                    mapping: None,
++                })
+             }
+-        } else {
+-            let item = self
+-                .item_state
+-                .lock()
+-                .unwrap()
+-                .table
+-                .remove(&item_id)
+-                .ok_or(RutabagaError::InvalidCrossDomainItemId)?;
+-
+-            match item {
+-                CrossDomainItem::WaylandKeymap(descriptor) => {
+-                    let hnd = RutabagaHandle {
+-                        os_handle: descriptor,
+-                        handle_type: RUTABAGA_MEM_HANDLE_TYPE_SHM,
+-                    };
+-
+-                    Ok(RutabagaResource {
+-                        resource_id,
+-                        handle: Some(Arc::new(hnd)),
+-                        blob: true,
+-                        blob_mem: resource_create_blob.blob_mem,
+-                        blob_flags: resource_create_blob.blob_flags,
+-                        map_info: Some(RUTABAGA_MAP_CACHE_CACHED | RUTABAGA_MAP_ACCESS_READ),
+-                        info_2d: None,
+-                        info_3d: None,
+-                        vulkan_info: None,
+-                        backing_iovecs: None,
+-                        component_mask: 1 << (RutabagaComponentType::CrossDomain as u8),
+-                        size: resource_create_blob.size,
+-                        mapping: None,
+-                    })
++            CrossDomainItem::ImageRequirements(reqs) => {
++                if reqs.size != resource_create_blob.size {
++                    return Err(RutabagaError::SpecViolation("blob size mismatch"));
+                 }
+-                _ => Err(RutabagaError::InvalidCrossDomainItemType),
++
++                // Strictly speaking, it's against the virtio-gpu spec to allocate memory in the context
++                // create blob function, which says "the actual allocation is done via
++                // VIRTIO_GPU_CMD_SUBMIT_3D."  However, atomic resource creation is easiest for the
++                // cross-domain use case, so whatever.
++                let hnd = match handle_opt {
++                    Some(handle) => handle,
++                    None => self.gralloc.lock().unwrap().allocate_memory(*reqs)?,
++                };
++
++                let info_3d = Resource3DInfo {
++                    width: reqs.info.width,
++                    height: reqs.info.height,
++                    drm_fourcc: reqs.info.drm_format.into(),
++                    strides: reqs.strides,
++                    offsets: reqs.offsets,
++                    modifier: reqs.modifier,
++                    guest_cpu_mappable: (resource_create_blob.blob_flags
++                        & RUTABAGA_BLOB_FLAG_USE_MAPPABLE)
++                        != 0,
++                };
++
++                Ok(RutabagaResource {
++                    resource_id,
++                    handle: Some(Arc::new(hnd)),
++                    blob: true,
++                    blob_mem: resource_create_blob.blob_mem,
++                    blob_flags: resource_create_blob.blob_flags,
++                    map_info: Some(reqs.map_info | RUTABAGA_MAP_ACCESS_RW),
++                    info_2d: None,
++                    info_3d: Some(info_3d),
++                    vulkan_info: reqs.vulkan_info,
++                    backing_iovecs: None,
++                    component_mask: 1 << (RutabagaComponentType::CrossDomain as u8),
++                    size: resource_create_blob.size,
++                    mapping: None,
++                })
+             }
++            id => Err(RutabagaError::InvalidCrossDomainItemType),
+         }
+     }
+ 
+-- 
+2.42.0
+
diff --git a/pkgs/by-name/ru/rutabaga-gfx-ffi/package.nix b/pkgs/by-name/ru/rutabaga-gfx-ffi/package.nix
new file mode 100644
index 000000000000..c92965f43cd8
--- /dev/null
+++ b/pkgs/by-name/ru/rutabaga-gfx-ffi/package.nix
@@ -0,0 +1,48 @@
+{ aemu
+, rustPlatform
+, fetchgit
+, pkg-config
+, gfxstream
+, libdrm
+, lib
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "rutabaga_gfx_ffi";
+  version = "unstable-2023-12-20";
+
+  src = fetchgit {
+    url = "https://chromium.googlesource.com/crosvm/crosvm";
+    rev = "46279a0c03f8892f22ebd8c0dc19e4a6dc8aac41";
+    hash = "sha256-xHT3uWPGVqXFr5G08jliti5RXSsZLb6fH8eiy8cyzNY=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    ./0001-rutabaga_gfx-don-t-clone-wayland-memfd-file-descript.patch
+    ./0002-rutabaga_gfx-super-ugly-workaround-to-get-private-ke.patch
+    ./0003-rutabaga_gfx-fix-stale-cross-domain-keymap-resources.patch
+  ];
+
+  buildPhase = ''
+    cd rutabaga_gfx/ffi
+    make build
+  '';
+
+  installPhase = ''
+    make install prefix=$out
+  '';
+
+  cargoHash = "sha256-lOC0bK/nePSQCkxKHjD6xAVyvx0xGRFm/5+2jEKfwQs=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ gfxstream aemu libdrm ];
+
+  meta = with lib; {
+    description = "FFI bindings for rutabaga_gfx";
+    homepage = "https://crosvm.dev/book/appendix/rutabaga_gfx.html";
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ mic92 ];
+  };
+}
