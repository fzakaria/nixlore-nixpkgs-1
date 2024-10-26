From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qemu-utils is not reproducible
Date: Sat, 26 Oct 2024 06:29:22 +0000
Message-ID: <351351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351351
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: derivation '/nix/store/il6annjr6i2hydvpr4kva0qxkbk835fi-qemu-utils-9.1.1.drv'
may not be deterministic:
output '/nix/store/nprz02qpz0vbx11xxq65fj3qghp7v57s-qemu-utils-9.1.1' differs from
'/nix/store/nprz02qpz0vbx11xxq65fj3qghp7v57s-qemu-utils-9.1.1.check'
```
### Steps To Reproduce

#### 1. Build the package
```
nix build --rebuild --keep-failed github:NixOS/nixpkgs/8b052aac04356e25b6ec1058c86de8792440362d#qemu-utils
```
#### 2. Compare the build artifacts

Diffoscope output
```
--- /nix/store/nprz02qpz0vbx11xxq65fj3qghp7v57s-qemu-utils-9.1.1/
+++ /nix/store/nprz02qpz0vbx11xxq65fj3qghp7v57s-qemu-utils-9.1.1.check/
│   --- /nix/store/nprz02qpz0vbx11xxq65fj3qghp7v57s-qemu-utils-9.1.1/share
├── +++ /nix/store/nprz02qpz0vbx11xxq65fj3qghp7v57s-qemu-utils-9.1.1.check/share
│ │   --- /nix/store/nprz02qpz0vbx11xxq65fj3qghp7v57s-qemu-utils-9.1.1/share/doc
│ ├── +++ /nix/store/nprz02qpz0vbx11xxq65fj3qghp7v57s-qemu-utils-9.1.1.check/share/doc
│ │ │   --- /nix/store/nprz02qpz0vbx11xxq65fj3qghp7v57s-qemu-utils-9.1.1/share/doc/qemu-utils
│ │ ├── +++ /nix/store/nprz02qpz0vbx11xxq65fj3qghp7v57s-qemu-utils-9.1.1.check/share/doc/qemu-utils
│ │ │ │   --- /nix/store/nprz02qpz0vbx11xxq65fj3qghp7v57s-qemu-utils-9.1.1/share/doc/qemu-utils/qemu
│ │ │ ├── +++ /nix/store/nprz02qpz0vbx11xxq65fj3qghp7v57s-qemu-utils-9.1.1.check/share/doc/qemu-utils/qemu
│ │ │ │ │   --- /nix/store/nprz02qpz0vbx11xxq65fj3qghp7v57s-qemu-utils-9.1.1/share/doc/qemu-utils/qemu/objects.inv
│ │ │ │ ├── +++ /nix/store/nprz02qpz0vbx11xxq65fj3qghp7v57s-qemu-utils-9.1.1.check/share/doc/qemu-utils/qemu/objects.inv
│ │ │ │ │ ├── Sphinx inventory
│ │ │ │ │ │ @@ -63,18 +63,18 @@
│ │ │ │ │ │  org.qemu.Display1.Listener dbus:interface 1 interop/dbus-display.html#$ -
│ │ │ │ │ │  org.qemu.Display1.Listener.Win32.D3d11 dbus:interface 1 interop/dbus-display.html#$ -
│ │ │ │ │ │  org.qemu.Display1.Listener.Win32.Map dbus:interface 1 interop/dbus-display.html#$ -
│ │ │ │ │ │  org.qemu.Display1.Mouse dbus:interface 1 interop/dbus-display.html#$ -
│ │ │ │ │ │  org.qemu.Display1.MultiTouch dbus:interface 1 interop/dbus-display.html#$ -
│ │ │ │ │ │  org.qemu.Display1.VM dbus:interface 1 interop/dbus-display.html#$ -
│ │ │ │ │ │  org.qemu.VMState1 dbus:interface 1 interop/dbus-vmstate.html#$ -
│ │ │ │ │ │ -VHDX.block_size std:cmdoption 1 system/images.html#cmdoption-VHDX-arg-block_size -
│ │ │ │ │ │ -VHDX.block_state_zero std:cmdoption 1 system/images.html#cmdoption-VHDX-arg-block_state_zero -
│ │ │ │ │ │ -VHDX.log_size std:cmdoption 1 system/images.html#cmdoption-VHDX-arg-log_size -
│ │ │ │ │ │ -VHDX.subformat std:cmdoption 1 system/images.html#cmdoption-VHDX-arg-subformat -
│ │ │ │ │ │ +VHDX.block_size std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-VHDX-arg-block_size -
│ │ │ │ │ │ +VHDX.block_state_zero std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-VHDX-arg-block_state_zero -
│ │ │ │ │ │ +VHDX.log_size std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-VHDX-arg-log_size -
│ │ │ │ │ │ +VHDX.subformat std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-VHDX-arg-subformat -
│ │ │ │ │ │  about/build-platforms std:doc -1 about/build-platforms.html Supported build platforms
│ │ │ │ │ │  about/deprecated std:doc -1 about/deprecated.html Deprecated features
│ │ │ │ │ │  about/emulation std:doc -1 about/emulation.html Emulation
│ │ │ │ │ │  about/index std:doc -1 about/index.html About QEMU
│ │ │ │ │ │  about/license std:doc -1 about/license.html License
│ │ │ │ │ │  about/removed-features std:doc -1 about/removed-features.html Removed features
│ │ │ │ │ │  accelerators std:label -1 system/introduction.html#$ Virtualisation Accelerators
│ │ │ │ │ │ @@ -194,41 +194,41 @@
│ │ │ │ │ │  disk images std:label -1 system/images.html#disk-images Disk Images
│ │ │ │ │ │  disk_005fimages_005fquickstart std:label -1 system/images.html#disk-005fimages-005fquickstart Quick start for disk image creation
│ │ │ │ │ │  disk_005fimages_005fsnapshot_005fmode std:label -1 system/images.html#disk-005fimages-005fsnapshot-005fmode Snapshot mode
│ │ │ │ │ │  do_not_send_as_an_attachment std:label -1 devel/submitting-a-patch.html#do-not-send-as-an-attachment Do not send as an attachment
│ │ │ │ │ │  dont_include_irrelevant_changes std:label -1 devel/submitting-a-patch.html#dont-include-irrelevant-changes Don’t include irrelevant changes
│ │ │ │ │ │  enum-value std:label -1 devel/qapi-code-gen.html#$ Enumeration types
│ │ │ │ │ │  feature std:label -1 devel/qapi-code-gen.html#$ Features
│ │ │ │ │ │ -filter-drivers.preallocate std:cmdoption 1 system/images.html#cmdoption-filter-drivers-arg-preallocate -
│ │ │ │ │ │ +filter-drivers.preallocate std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-filter-drivers-arg-preallocate -
│ │ │ │ │ │  gdb usage std:label -1 system/gdb.html#gdb-usage GDB usage
│ │ │ │ │ │  genindex std:label -1 genindex.html Index
│ │ │ │ │ │  guest-host-interface std:label -1 specs/ppc-spapr-hotplug.html#$ Guest->Host interface to manage dynamic resources
│ │ │ │ │ │  gui_keys std:label -1 system/keys.html#gui-keys Keys in the graphical frontends
│ │ │ │ │ │  host_005fusb_005fdevices std:label -1 system/devices/usb.html#host-005fusb-005fdevices Using host USB devices on a Linux host
│ │ │ │ │ │  hot-plug-unplug-event-structure std:label -1 specs/ppc-spapr-hotplug.html#$ Hot plug/unplug event structure
│ │ │ │ │ │  if_you_cannot_send_patch_emails std:label -1 devel/submitting-a-patch.html#if-you-cannot-send-patch-emails If you cannot send patch emails
│ │ │ │ │ │  if_your_patch_seems_to_have_been_ignored std:label -1 devel/submitting-a-patch.html#if-your-patch-seems-to-have-been-ignored If your patch seems to have been ignored
│ │ │ │ │ │  igb std:label -1 system/devices/igb.html#$ -
│ │ │ │ │ │ -image-formats.VHDX std:cmdoption 1 system/images.html#cmdoption-image-formats-arg-VHDX -
│ │ │ │ │ │ -image-formats.backing_file std:cmdoption 1 system/images.html#cmdoption-image-formats-arg-backing_file -
│ │ │ │ │ │ -image-formats.bochs std:cmdoption 1 system/images.html#cmdoption-image-formats-arg-bochs -
│ │ │ │ │ │ -image-formats.cloop std:cmdoption 1 system/images.html#cmdoption-image-formats-arg-cloop -
│ │ │ │ │ │ -image-formats.compat6 std:cmdoption 1 system/images.html#cmdoption-image-formats-arg-compat6 -
│ │ │ │ │ │ -image-formats.dmg std:cmdoption 1 system/images.html#cmdoption-image-formats-arg-dmg -
│ │ │ │ │ │ -image-formats.hwversion std:cmdoption 1 system/images.html#cmdoption-image-formats-arg-hwversion -
│ │ │ │ │ │ -image-formats.luks std:cmdoption 1 system/images.html#cmdoption-image-formats-arg-luks -
│ │ │ │ │ │ -image-formats.parallels std:cmdoption 1 system/images.html#cmdoption-image-formats-arg-parallels -
│ │ │ │ │ │ -image-formats.qcow std:cmdoption 1 system/images.html#cmdoption-image-formats-arg-qcow -
│ │ │ │ │ │ -image-formats.qcow2 std:cmdoption 1 system/images.html#cmdoption-image-formats-arg-qcow2 -
│ │ │ │ │ │ -image-formats.qed std:cmdoption 1 system/images.html#cmdoption-image-formats-arg-qed -
│ │ │ │ │ │ -image-formats.raw std:cmdoption 1 system/images.html#cmdoption-image-formats-arg-raw -
│ │ │ │ │ │ -image-formats.subformat std:cmdoption 1 system/images.html#cmdoption-image-formats-arg-subformat -
│ │ │ │ │ │ -image-formats.vdi std:cmdoption 1 system/images.html#cmdoption-image-formats-arg-vdi -
│ │ │ │ │ │ -image-formats.vmdk std:cmdoption 1 system/images.html#cmdoption-image-formats-arg-vmdk -
│ │ │ │ │ │ -image-formats.vpc std:cmdoption 1 system/images.html#cmdoption-image-formats-arg-vpc -
│ │ │ │ │ │ +image-formats.VHDX std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-image-formats-arg-VHDX -
│ │ │ │ │ │ +image-formats.backing_file std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-image-formats-arg-backing_file -
│ │ │ │ │ │ +image-formats.bochs std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-image-formats-arg-bochs -
│ │ │ │ │ │ +image-formats.cloop std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-image-formats-arg-cloop -
│ │ │ │ │ │ +image-formats.compat6 std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-image-formats-arg-compat6 -
│ │ │ │ │ │ +image-formats.dmg std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-image-formats-arg-dmg -
│ │ │ │ │ │ +image-formats.hwversion std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-image-formats-arg-hwversion -
│ │ │ │ │ │ +image-formats.luks std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-image-formats-arg-luks -
│ │ │ │ │ │ +image-formats.parallels std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-image-formats-arg-parallels -
│ │ │ │ │ │ +image-formats.qcow std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-image-formats-arg-qcow -
│ │ │ │ │ │ +image-formats.qcow2 std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-image-formats-arg-qcow2 -
│ │ │ │ │ │ +image-formats.qed std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-image-formats-arg-qed -
│ │ │ │ │ │ +image-formats.raw std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-image-formats-arg-raw -
│ │ │ │ │ │ +image-formats.subformat std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-image-formats-arg-subformat -
│ │ │ │ │ │ +image-formats.vdi std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-image-formats-arg-vdi -
│ │ │ │ │ │ +image-formats.vmdk std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-image-formats-arg-vmdk -
│ │ │ │ │ │ +image-formats.vpc std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-image-formats-arg-vpc -
│ │ │ │ │ │  include_a_meaningful_cover_letter std:label -1 devel/submitting-a-patch.html#include-a-meaningful-cover-letter Include a meaningful cover letter
│ │ │ │ │ │  include_version_history_in_patchset_revisions std:label -1 devel/submitting-a-patch.html#include-version-history-in-patchset-revisions Include version history in patchset revisions
│ │ │ │ │ │  index std:doc -1 index.html Welcome to QEMU’s documentation!
│ │ │ │ │ │  interacting with a qemu instance std:label -1 interop/live-block-operations.html#interacting-with-a-qemu-instance Interacting with a QEMU instance
│ │ │ │ │ │  interop/barrier std:doc -1 interop/barrier.html Barrier client protocol
│ │ │ │ │ │  interop/bitmaps std:doc -1 interop/bitmaps.html Dirty Bitmaps and Incremental Backup
│ │ │ │ │ │  interop/dbus std:doc -1 interop/dbus.html D-Bus
│ │ │ │ │ │ @@ -253,21 +253,21 @@
│ │ │ │ │ │  is_my_patch_in std:label -1 devel/submitting-a-patch.html#is-my-patch-in Is my patch in?
│ │ │ │ │ │  kconfig std:label -1 devel/kconfig.html#$ QEMU and Kconfig
│ │ │ │ │ │  keyboard std:label -1 system/devices/keyboard.html#$ Sparc32 keyboard
│ │ │ │ │ │  keys in the character backend multiplexer std:label -1 system/mux-chardev.html#keys-in-the-character-backend-multiplexer Keys in the character backend multiplexer
│ │ │ │ │ │  license std:label -1 about/license.html#$ License
│ │ │ │ │ │  live block operations std:label -1 interop/live-block-operations.html#live-block-operations Live Block Device Operations
│ │ │ │ │ │  lopar std:label -1 system/ppc/pseries.html#$ -
│ │ │ │ │ │ -luks.cipher-alg std:cmdoption 1 system/images.html#cmdoption-luks-arg-cipher-alg -
│ │ │ │ │ │ -luks.cipher-mode std:cmdoption 1 system/images.html#cmdoption-luks-arg-cipher-mode -
│ │ │ │ │ │ -luks.hash-alg std:cmdoption 1 system/images.html#cmdoption-luks-arg-hash-alg -
│ │ │ │ │ │ -luks.iter-time std:cmdoption 1 system/images.html#cmdoption-luks-arg-iter-time -
│ │ │ │ │ │ -luks.ivgen-alg std:cmdoption 1 system/images.html#cmdoption-luks-arg-ivgen-alg -
│ │ │ │ │ │ -luks.ivgen-hash-alg std:cmdoption 1 system/images.html#cmdoption-luks-arg-ivgen-hash-alg -
│ │ │ │ │ │ -luks.key-secret std:cmdoption 1 system/images.html#cmdoption-luks-arg-key-secret -
│ │ │ │ │ │ +luks.cipher-alg std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-luks-arg-cipher-alg -
│ │ │ │ │ │ +luks.cipher-mode std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-luks-arg-cipher-mode -
│ │ │ │ │ │ +luks.hash-alg std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-luks-arg-hash-alg -
│ │ │ │ │ │ +luks.iter-time std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-luks-arg-iter-time -
│ │ │ │ │ │ +luks.ivgen-alg std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-luks-arg-ivgen-alg -
│ │ │ │ │ │ +luks.ivgen-hash-alg std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-luks-arg-ivgen-hash-alg -
│ │ │ │ │ │ +luks.key-secret std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-luks-arg-key-secret -
│ │ │ │ │ │  maintainer_keys std:label -1 devel/maintainers.html#maintainer-keys Maintainer GPG Keys
│ │ │ │ │ │  maintainers std:label -1 devel/maintainers.html#$ The Role of Maintainers
│ │ │ │ │ │  make_code_motion_patches_easy_to_review std:label -1 devel/submitting-a-patch.html#make-code-motion-patches-easy-to-review Make code motion patches easy to review
│ │ │ │ │ │  members std:label -1 devel/qapi-code-gen.html#$ -
│ │ │ │ │ │  migrating_backend_state std:label -1 interop/vhost-user.html#migrating-backend-state Migrating back-end state
│ │ │ │ │ │  mips-system-emulator std:label -1 system/target-mips.html#$ MIPS System emulator
│ │ │ │ │ │  modindex std:label -1 py-modindex.html Module Index
│ │ │ │ │ │ @@ -280,43 +280,43 @@
│ │ │ │ │ │  openrisc-system-emulator std:label -1 system/target-openrisc.html#$ OpenRISC System emulator
│ │ │ │ │ │  participating_in_code_review std:label -1 devel/submitting-a-patch.html#participating-in-code-review Participating in Code Review
│ │ │ │ │ │  patch_emails_must_include_a_signed_off_by_line std:label -1 devel/submitting-a-patch.html#patch-emails-must-include-a-signed-off-by-line Patch emails must include a Signed-off-by: line
│ │ │ │ │ │  pay_attention_to_review_comments std:label -1 devel/submitting-a-patch.html#pay-attention-to-review-comments Pay attention to review comments
│ │ │ │ │ │  power-papr-protected-execution-facility-pef std:label -1 system/ppc/pseries.html#$ POWER (PAPR) Protected Execution Facility (PEF)
│ │ │ │ │ │  powerpc-system-emulator std:label -1 system/target-ppc.html#$ PowerPC System emulator
│ │ │ │ │ │  pragma std:label -1 devel/qapi-code-gen.html#$ Pragma directives
│ │ │ │ │ │ -preallocate.prealloc-align std:cmdoption 1 system/images.html#cmdoption-preallocate-arg-prealloc-align -
│ │ │ │ │ │ -preallocate.prealloc-size std:cmdoption 1 system/images.html#cmdoption-preallocate-arg-prealloc-size -
│ │ │ │ │ │ +preallocate.prealloc-align std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-preallocate-arg-prealloc-align -
│ │ │ │ │ │ +preallocate.prealloc-size std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-preallocate-arg-prealloc-size -
│ │ │ │ │ │  proper_use_of_reviewed_by_tags_can_aid_review std:label -1 devel/submitting-a-patch.html#proper-use-of-reviewed-by-tags-can-aid-review Proper use of Reviewed-by: tags can aid review
│ │ │ │ │ │  py-modindex std:label -1 py-modindex.html Python Module Index
│ │ │ │ │ │ -qcow.backing_file std:cmdoption 1 system/images.html#cmdoption-qcow-arg-backing_file -
│ │ │ │ │ │ -qcow.encrypt.format std:cmdoption 1 system/images.html#cmdoption-qcow-arg-encrypt.format -
│ │ │ │ │ │ -qcow.encrypt.key-secret std:cmdoption 1 system/images.html#cmdoption-qcow-arg-encrypt.key-secret -
│ │ │ │ │ │ -qcow.encryption std:cmdoption 1 system/images.html#cmdoption-qcow-arg-encryption -
│ │ │ │ │ │ -qcow2.backing_file std:cmdoption 1 system/images.html#cmdoption-qcow2-arg-backing_file -
│ │ │ │ │ │ -qcow2.backing_fmt std:cmdoption 1 system/images.html#cmdoption-qcow2-arg-backing_fmt -
│ │ │ │ │ │ -qcow2.cluster_size std:cmdoption 1 system/images.html#cmdoption-qcow2-arg-cluster_size -
│ │ │ │ │ │ -qcow2.compat std:cmdoption 1 system/images.html#cmdoption-qcow2-arg-compat -
│ │ │ │ │ │ -qcow2.encrypt.cipher-alg std:cmdoption 1 system/images.html#cmdoption-qcow2-arg-encrypt.cipher-alg -
│ │ │ │ │ │ -qcow2.encrypt.cipher-mode std:cmdoption 1 system/images.html#cmdoption-qcow2-arg-encrypt.cipher-mode -
│ │ │ │ │ │ -qcow2.encrypt.format std:cmdoption 1 system/images.html#cmdoption-qcow2-arg-encrypt.format -
│ │ │ │ │ │ -qcow2.encrypt.hash-alg std:cmdoption 1 system/images.html#cmdoption-qcow2-arg-encrypt.hash-alg -
│ │ │ │ │ │ -qcow2.encrypt.iter-time std:cmdoption 1 system/images.html#cmdoption-qcow2-arg-encrypt.iter-time -
│ │ │ │ │ │ -qcow2.encrypt.ivgen-alg std:cmdoption 1 system/images.html#cmdoption-qcow2-arg-encrypt.ivgen-alg -
│ │ │ │ │ │ -qcow2.encrypt.ivgen-hash-alg std:cmdoption 1 system/images.html#cmdoption-qcow2-arg-encrypt.ivgen-hash-alg -
│ │ │ │ │ │ -qcow2.encrypt.key-secret std:cmdoption 1 system/images.html#cmdoption-qcow2-arg-encrypt.key-secret -
│ │ │ │ │ │ -qcow2.encryption std:cmdoption 1 system/images.html#cmdoption-qcow2-arg-encryption -
│ │ │ │ │ │ -qcow2.lazy_refcounts std:cmdoption 1 system/images.html#cmdoption-qcow2-arg-lazy_refcounts -
│ │ │ │ │ │ -qcow2.nocow std:cmdoption 1 system/images.html#cmdoption-qcow2-arg-nocow -
│ │ │ │ │ │ -qcow2.preallocation std:cmdoption 1 system/images.html#cmdoption-qcow2-arg-preallocation -
│ │ │ │ │ │ +qcow.backing_file std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow-arg-backing_file -
│ │ │ │ │ │ +qcow.encrypt.format std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow-arg-encrypt.format -
│ │ │ │ │ │ +qcow.encrypt.key-secret std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow-arg-encrypt.key-secret -
│ │ │ │ │ │ +qcow.encryption std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow-arg-encryption -
│ │ │ │ │ │ +qcow2.backing_file std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow2-arg-backing_file -
│ │ │ │ │ │ +qcow2.backing_fmt std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow2-arg-backing_fmt -
│ │ │ │ │ │ +qcow2.cluster_size std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow2-arg-cluster_size -
│ │ │ │ │ │ +qcow2.compat std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow2-arg-compat -
│ │ │ │ │ │ +qcow2.encrypt.cipher-alg std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow2-arg-encrypt.cipher-alg -
│ │ │ │ │ │ +qcow2.encrypt.cipher-mode std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow2-arg-encrypt.cipher-mode -
│ │ │ │ │ │ +qcow2.encrypt.format std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow2-arg-encrypt.format -
│ │ │ │ │ │ +qcow2.encrypt.hash-alg std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow2-arg-encrypt.hash-alg -
│ │ │ │ │ │ +qcow2.encrypt.iter-time std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow2-arg-encrypt.iter-time -
│ │ │ │ │ │ +qcow2.encrypt.ivgen-alg std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow2-arg-encrypt.ivgen-alg -
│ │ │ │ │ │ +qcow2.encrypt.ivgen-hash-alg std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow2-arg-encrypt.ivgen-hash-alg -
│ │ │ │ │ │ +qcow2.encrypt.key-secret std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow2-arg-encrypt.key-secret -
│ │ │ │ │ │ +qcow2.encryption std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow2-arg-encryption -
│ │ │ │ │ │ +qcow2.lazy_refcounts std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow2-arg-lazy_refcounts -
│ │ │ │ │ │ +qcow2.nocow std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow2-arg-nocow -
│ │ │ │ │ │ +qcow2.preallocation std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qcow2-arg-preallocation -
│ │ │ │ │ │  qdev-api std:label -1 devel/qdev-api.html#$ QEMU Device (qdev) API Reference
│ │ │ │ │ │ -qed.backing_file std:cmdoption 1 system/images.html#cmdoption-qed-arg-backing_file -
│ │ │ │ │ │ -qed.backing_fmt std:cmdoption 1 system/images.html#cmdoption-qed-arg-backing_fmt -
│ │ │ │ │ │ -qed.cluster_size std:cmdoption 1 system/images.html#cmdoption-qed-arg-cluster_size -
│ │ │ │ │ │ -qed.table_size std:cmdoption 1 system/images.html#cmdoption-qed-arg-table_size -
│ │ │ │ │ │ +qed.backing_file std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qed-arg-backing_file -
│ │ │ │ │ │ +qed.backing_fmt std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qed-arg-backing_fmt -
│ │ │ │ │ │ +qed.cluster_size std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qed-arg-cluster_size -
│ │ │ │ │ │ +qed.table_size std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-qed-arg-table_size -
│ │ │ │ │ │  qemu monitor std:label -1 system/monitor.html#qemu-monitor QEMU Monitor
│ │ │ │ │ │  qemu-ga.--allow-rpcs std:cmdoption 1 interop/qemu-ga.html#cmdoption-qemu-ga-a -
│ │ │ │ │ │  qemu-ga.--block-rpcs std:cmdoption 1 interop/qemu-ga.html#cmdoption-qemu-ga-b -
│ │ │ │ │ │  qemu-ga.--config std:cmdoption 1 interop/qemu-ga.html#cmdoption-qemu-ga-c -
│ │ │ │ │ │  qemu-ga.--daemon std:cmdoption 1 interop/qemu-ga.html#cmdoption-qemu-ga-d -
│ │ │ │ │ │  qemu-ga.--dump-conf std:cmdoption 1 interop/qemu-ga.html#cmdoption-qemu-ga-D -
│ │ │ │ │ │  qemu-ga.--fsfreeze-hook std:cmdoption 1 interop/qemu-ga.html#cmdoption-qemu-ga-F -
│ │ │ │ │ │ @@ -528,15 +528,15 @@
│ │ │ │ │ │  qemu-vmsr-helper.-u std:cmdoption 1 tools/qemu-vmsr-helper.html#cmdoption-qemu-vmsr-helper-u -
│ │ │ │ │ │  qemu-vmsr-helper.-v std:cmdoption 1 tools/qemu-vmsr-helper.html#cmdoption-qemu-vmsr-helper-v -
│ │ │ │ │ │  qgraph std:label -1 devel/qgraph.html#$ Qtest Driver Framework
│ │ │ │ │ │  qmp ref std:label -1 interop/qemu-qmp-ref.html#qmp-ref QEMU QMP Reference Manual
│ │ │ │ │ │  qom std:label -1 devel/qom.html#$ The QEMU Object Model (QOM)
│ │ │ │ │ │  qom-api std:label -1 devel/qom-api.html#$ QEMU Object Model (QOM) API Reference
│ │ │ │ │ │  qtest-protocol std:label -1 devel/qtest.html#$ QTest Protocol
│ │ │ │ │ │ -raw.preallocation std:cmdoption 1 system/images.html#cmdoption-raw-arg-preallocation -
│ │ │ │ │ │ +raw.preallocation std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-raw-arg-preallocation -
│ │ │ │ │ │  replay std:label -1 system/replay.html#$ -
│ │ │ │ │ │  reply_ack std:label -1 interop/vhost-user.html#reply-ack VHOST_USER_PROTOCOL_F_REPLY_ACK
│ │ │ │ │ │  return_the_favor std:label -1 devel/submitting-a-patch.html#return-the-favor Return the favor
│ │ │ │ │ │  risc-v-system-emulator std:label -1 system/target-riscv.html#$ RISC-V System emulator
│ │ │ │ │ │  rx-system-emulator std:label -1 system/target-rx.html#$ RX System emulator
│ │ │ │ │ │  s390x-system-emulator std:label -1 system/target-s390x.html#$ s390x System emulator
│ │ │ │ │ │  search std:label -1 search.html Search Page
│ │ │ │ │ │ @@ -749,15 +749,15 @@
│ │ │ │ │ │  type-ref std:label -1 devel/qapi-code-gen.html#$ Type references and array types
│ │ │ │ │ │  use_git_format_patch std:label -1 devel/submitting-a-patch.html#use-git-format-patch Use git format-patch
│ │ │ │ │ │  use_the_qemu_coding_style std:label -1 devel/submitting-a-patch.html#use-the-qemu-coding-style Use the QEMU coding style
│ │ │ │ │ │  use_the_rfc_tag_if_needed std:label -1 devel/submitting-a-patch.html#use-the-rfc-tag-if-needed Use the RFC tag if needed
│ │ │ │ │ │  user mode emulation std:label -1 user/index.html#user-mode-emulation User Mode Emulation
│ │ │ │ │ │  user/index std:doc -1 user/index.html User Mode Emulation
│ │ │ │ │ │  user/main std:doc -1 user/main.html QEMU User space emulator
│ │ │ │ │ │ -vdi.static std:cmdoption 1 system/images.html#cmdoption-vdi-arg-static -
│ │ │ │ │ │ +vdi.static std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-vdi-arg-static -
│ │ │ │ │ │  vhost_user std:label -1 system/devices/vhost-user.html#vhost-user vhost-user back ends
│ │ │ │ │ │  vhost_user_input std:label -1 system/devices/vhost-user-input.html#vhost-user-input QEMU vhost-user-input - Input emulation
│ │ │ │ │ │  vhost_user_proto std:label -1 interop/vhost-user.html#vhost-user-proto Vhost-user Protocol
│ │ │ │ │ │  vhost_user_rng std:label -1 system/devices/vhost-user-rng.html#vhost-user-rng QEMU vhost-user-rng - RNG emulation
│ │ │ │ │ │  virtfs-proxy-helper.--fd std:cmdoption 1 tools/virtfs-proxy-helper.html#cmdoption-virtfs-proxy-helper-f -
│ │ │ │ │ │  virtfs-proxy-helper.--gid std:cmdoption 1 tools/virtfs-proxy-helper.html#cmdoption-virtfs-proxy-helper-g -
│ │ │ │ │ │  virtfs-proxy-helper.--nodaemon std:cmdoption 1 tools/virtfs-proxy-helper.html#cmdoption-virtfs-proxy-helper-n -
│ │ │ │ │ │ @@ -777,12 +777,12 @@
│ │ │ │ │ │  vnc_005fsec_005fcertificate_005fpw std:label -1 system/vnc-security.html#vnc-005fsec-005fcertificate-005fpw With x509 certificates, client verification and passwords
│ │ │ │ │ │  vnc_005fsec_005fcertificate_005fsasl std:label -1 system/vnc-security.html#vnc-005fsec-005fcertificate-005fsasl With x509 certificates and SASL authentication
│ │ │ │ │ │  vnc_005fsec_005fcertificate_005fverify std:label -1 system/vnc-security.html#vnc-005fsec-005fcertificate-005fverify With x509 certificates and client verification
│ │ │ │ │ │  vnc_005fsec_005fnone std:label -1 system/vnc-security.html#vnc-005fsec-005fnone Without passwords
│ │ │ │ │ │  vnc_005fsec_005fpassword std:label -1 system/vnc-security.html#vnc-005fsec-005fpassword With passwords
│ │ │ │ │ │  vnc_005fsec_005fsasl std:label -1 system/vnc-security.html#vnc-005fsec-005fsasl With SASL authentication
│ │ │ │ │ │  vnc_005fsetup_005fsasl std:label -1 system/vnc-security.html#vnc-005fsetup-005fsasl Configuring SASL mechanisms
│ │ │ │ │ │ -vpc.subformat std:cmdoption 1 system/images.html#cmdoption-vpc-arg-subformat -
│ │ │ │ │ │ +vpc.subformat std:cmdoption 1 system/qemu-block-drivers.html#cmdoption-vpc-arg-subformat -
│ │ │ │ │ │  when_resending_patches_add_a_version_tag std:label -1 devel/submitting-a-patch.html#when-resending-patches-add-a-version-tag When resending patches add a version tag
│ │ │ │ │ │  write_a_meaningful_commit_message std:label -1 devel/submitting-a-patch.html#write-a-meaningful-commit-message Write a meaningful commit message
│ │ │ │ │ │  writing_your_patches std:label -1 devel/submitting-a-patch.html#writing-your-patches Writing your Patches
│ │ │ │ │ │  xtensa-system-emulator std:label -1 system/target-xtensa.html#$ Xtensa System emulator
│ │ │ │ │ ├── stat {}
│ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │  
│ │ │ │ │ │ -  Size: 13173     	Blocks: 32         IO Block: 4096   regular file
│ │ │ │ │ │ +  Size: 13202     	Blocks: 32         IO Block: 4096   regular file
│ │ │ │ │ │  Device: 0,48	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │  
│ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │ │   --- /nix/store/nprz02qpz0vbx11xxq65fj3qghp7v57s-qemu-utils-9.1.1/share/doc/qemu-utils/qemu/searchindex.js
│ │ │ │ ├── +++ /nix/store/nprz02qpz0vbx11xxq65fj3qghp7v57s-qemu-utils-9.1.1.check/share/doc/qemu-utils/qemu/searchindex.js
│ │ │ │ │ ├── js-beautify {}
│ │ │ │ │ │ @@ -14522,49 +14522,49 @@
│ │ │ │ │ │              [80, 1, 1, "org.qemu.Display1.Listener.UpdateDMABUF", "UpdateDMABUF"],
│ │ │ │ │ │              [80, 1, 1, "org.qemu.Display1.Listener.Win32.Map.UpdateMap", "UpdateMap"],
│ │ │ │ │ │              [80, 1, 1, "org.qemu.Display1.Listener.Win32.D3d11.UpdateTexture2d", "UpdateTexture2d"],
│ │ │ │ │ │              [80, 0, 1, "org.qemu.Display1.Console.Width", "Width"],
│ │ │ │ │ │              [80, 1, 1, "org.qemu.Display1.AudioOutListener.Write", "Write"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "VHDX": [
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-VHDX-arg-block_size", "block_size"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-VHDX-arg-block_state_zero", "block_state_zero"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-VHDX-arg-log_size", "log_size"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-VHDX-arg-subformat", "subformat"]
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-VHDX-arg-block_size", "block_size"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-VHDX-arg-block_state_zero", "block_state_zero"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-VHDX-arg-log_size", "log_size"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-VHDX-arg-subformat", "subformat"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "filter-drivers": [
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-filter-drivers-arg-preallocate", "preallocate"]
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-filter-drivers-arg-preallocate", "preallocate"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "image-formats": [
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-image-formats-arg-VHDX", "VHDX"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-image-formats-arg-backing_file", "backing_file"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-image-formats-arg-bochs", "bochs"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-image-formats-arg-cloop", "cloop"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-image-formats-arg-compat6", "compat6"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-image-formats-arg-dmg", "dmg"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-image-formats-arg-hwversion", "hwversion"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-image-formats-arg-luks", "luks"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-image-formats-arg-parallels", "parallels"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-image-formats-arg-qcow", "qcow"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-image-formats-arg-qcow2", "qcow2"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-image-formats-arg-qed", "qed"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-image-formats-arg-raw", "raw"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-image-formats-arg-subformat", "subformat"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-image-formats-arg-vdi", "vdi"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-image-formats-arg-vmdk", "vmdk"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-image-formats-arg-vpc", "vpc"]
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-image-formats-arg-VHDX", "VHDX"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-image-formats-arg-backing_file", "backing_file"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-image-formats-arg-bochs", "bochs"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-image-formats-arg-cloop", "cloop"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-image-formats-arg-compat6", "compat6"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-image-formats-arg-dmg", "dmg"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-image-formats-arg-hwversion", "hwversion"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-image-formats-arg-luks", "luks"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-image-formats-arg-parallels", "parallels"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-image-formats-arg-qcow", "qcow"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-image-formats-arg-qcow2", "qcow2"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-image-formats-arg-qed", "qed"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-image-formats-arg-raw", "raw"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-image-formats-arg-subformat", "subformat"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-image-formats-arg-vdi", "vdi"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-image-formats-arg-vmdk", "vmdk"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-image-formats-arg-vpc", "vpc"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "luks": [
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-luks-arg-cipher-alg", "cipher-alg"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-luks-arg-cipher-mode", "cipher-mode"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-luks-arg-hash-alg", "hash-alg"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-luks-arg-iter-time", "iter-time"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-luks-arg-ivgen-alg", "ivgen-alg"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-luks-arg-ivgen-hash-alg", "ivgen-hash-alg"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-luks-arg-key-secret", "key-secret"]
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-luks-arg-cipher-alg", "cipher-alg"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-luks-arg-cipher-mode", "cipher-mode"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-luks-arg-hash-alg", "hash-alg"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-luks-arg-iter-time", "iter-time"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-luks-arg-ivgen-alg", "ivgen-alg"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-luks-arg-ivgen-hash-alg", "ivgen-hash-alg"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-luks-arg-key-secret", "key-secret"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "org.qemu": [
│ │ │ │ │ │              [81, 2, 1, "", "VMState1"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "org.qemu.Display1": [
│ │ │ │ │ │              [80, 2, 1, "", "Audio"],
│ │ │ │ │ │              [80, 2, 1, "", "AudioInListener"],
│ │ │ │ │ │ @@ -14579,50 +14579,50 @@
│ │ │ │ │ │              [80, 2, 1, "", "VM"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "org.qemu.Display1.Listener.Win32": [
│ │ │ │ │ │              [80, 2, 1, "", "D3d11"],
│ │ │ │ │ │              [80, 2, 1, "", "Map"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "preallocate": [
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-preallocate-arg-prealloc-align", "prealloc-align"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-preallocate-arg-prealloc-size", "prealloc-size"]
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-preallocate-arg-prealloc-align", "prealloc-align"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-preallocate-arg-prealloc-size", "prealloc-size"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "qcow": [
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow-arg-backing_file", "backing_file"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow-arg-encryption", "encryption"]
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow-arg-backing_file", "backing_file"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow-arg-encryption", "encryption"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "qcow.encrypt": [
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow-arg-encrypt.format", "format"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow-arg-encrypt.key-secret", "key-secret"]
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow-arg-encrypt.format", "format"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow-arg-encrypt.key-secret", "key-secret"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "qcow2": [
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow2-arg-backing_file", "backing_file"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow2-arg-backing_fmt", "backing_fmt"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow2-arg-cluster_size", "cluster_size"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow2-arg-compat", "compat"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow2-arg-encryption", "encryption"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow2-arg-lazy_refcounts", "lazy_refcounts"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow2-arg-nocow", "nocow"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow2-arg-preallocation", "preallocation"]
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow2-arg-backing_file", "backing_file"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow2-arg-backing_fmt", "backing_fmt"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow2-arg-cluster_size", "cluster_size"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow2-arg-compat", "compat"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow2-arg-encryption", "encryption"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow2-arg-lazy_refcounts", "lazy_refcounts"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow2-arg-nocow", "nocow"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow2-arg-preallocation", "preallocation"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "qcow2.encrypt": [
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow2-arg-encrypt.cipher-alg", "cipher-alg"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow2-arg-encrypt.cipher-mode", "cipher-mode"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow2-arg-encrypt.format", "format"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow2-arg-encrypt.hash-alg", "hash-alg"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow2-arg-encrypt.iter-time", "iter-time"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow2-arg-encrypt.ivgen-alg", "ivgen-alg"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow2-arg-encrypt.ivgen-hash-alg", "ivgen-hash-alg"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qcow2-arg-encrypt.key-secret", "key-secret"]
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow2-arg-encrypt.cipher-alg", "cipher-alg"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow2-arg-encrypt.cipher-mode", "cipher-mode"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow2-arg-encrypt.format", "format"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow2-arg-encrypt.hash-alg", "hash-alg"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow2-arg-encrypt.iter-time", "iter-time"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow2-arg-encrypt.ivgen-alg", "ivgen-alg"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow2-arg-encrypt.ivgen-hash-alg", "ivgen-hash-alg"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qcow2-arg-encrypt.key-secret", "key-secret"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "qed": [
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qed-arg-backing_file", "backing_file"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qed-arg-backing_fmt", "backing_fmt"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qed-arg-cluster_size", "cluster_size"],
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-qed-arg-table_size", "table_size"]
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qed-arg-backing_file", "backing_file"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qed-arg-backing_fmt", "backing_fmt"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qed-arg-cluster_size", "cluster_size"],
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-qed-arg-table_size", "table_size"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "qemu-ga": [
│ │ │ │ │ │              [88, 3, 1, "cmdoption-qemu-ga-a", "--allow-rpcs"],
│ │ │ │ │ │              [88, 3, 1, "cmdoption-qemu-ga-b", "--block-rpcs"],
│ │ │ │ │ │              [88, 3, 1, "cmdoption-qemu-ga-c", "--config"],
│ │ │ │ │ │              [88, 3, 1, "cmdoption-qemu-ga-d", "--daemon"],
│ │ │ │ │ │              [88, 3, 1, "cmdoption-qemu-ga-D", "--dump-conf"],
│ │ │ │ │ │ @@ -14857,18 +14857,18 @@
│ │ │ │ │ │              [266, 3, 1, "cmdoption-qemu-vmsr-helper-h", "-h"],
│ │ │ │ │ │              [266, 3, 1, "cmdoption-qemu-vmsr-helper-k", "-k"],
│ │ │ │ │ │              [266, 3, 1, "cmdoption-qemu-vmsr-helper-q", "-q"],
│ │ │ │ │ │              [266, 3, 1, "cmdoption-qemu-vmsr-helper-u", "-u"],
│ │ │ │ │ │              [266, 3, 1, "cmdoption-qemu-vmsr-helper-v", "-v"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "raw": [
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-raw-arg-preallocation", "preallocation"]
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-raw-arg-preallocation", "preallocation"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "vdi": [
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-vdi-arg-static", "static"]
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-vdi-arg-static", "static"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "virtfs-proxy-helper": [
│ │ │ │ │ │              [267, 3, 1, "cmdoption-virtfs-proxy-helper-f", "--fd"],
│ │ │ │ │ │              [267, 3, 1, "cmdoption-virtfs-proxy-helper-g", "--gid"],
│ │ │ │ │ │              [267, 3, 1, "cmdoption-virtfs-proxy-helper-n", "--nodaemon"],
│ │ │ │ │ │              [267, 3, 1, "cmdoption-virtfs-proxy-helper-p", "--path"],
│ │ │ │ │ │              [267, 3, 1, "cmdoption-virtfs-proxy-helper-s", "--socket"],
│ │ │ │ │ │ @@ -14878,15 +14878,15 @@
│ │ │ │ │ │              [267, 3, 1, "cmdoption-virtfs-proxy-helper-h", "-h"],
│ │ │ │ │ │              [267, 3, 1, "cmdoption-virtfs-proxy-helper-n", "-n"],
│ │ │ │ │ │              [267, 3, 1, "cmdoption-virtfs-proxy-helper-p", "-p"],
│ │ │ │ │ │              [267, 3, 1, "cmdoption-virtfs-proxy-helper-s", "-s"],
│ │ │ │ │ │              [267, 3, 1, "cmdoption-virtfs-proxy-helper-u", "-u"]
│ │ │ │ │ │          ],
│ │ │ │ │ │          "vpc": [
│ │ │ │ │ │ -            [201, 3, 1, "cmdoption-vpc-arg-subformat", "subformat"]
│ │ │ │ │ │ +            [224, 3, 1, "cmdoption-vpc-arg-subformat", "subformat"]
│ │ │ │ │ │          ]
│ │ │ │ │ │      },
│ │ │ │ │ │      "objnames": {
│ │ │ │ │ │          "0": ["dbus", "member", "member"],
│ │ │ │ │ │          "1": ["dbus", "method", "D-Bus method"],
│ │ │ │ │ │          "2": ["dbus", "interface", "D-Bus interface"],
│ │ │ │ │ │          "3": ["std", "cmdoption", "program option"]
```
#### 3. Examine the build log

[Build log](https://gist.github.com/jcaesar/fd07820a9efc32869ca97fd735c0f065) (huge and uninteresting)

### Side note

This issue is not of particular importance to me, I just wanted to throw it onto the pile. :/

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351351
