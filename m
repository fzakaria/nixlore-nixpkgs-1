From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libqmi: fails to cross-compile
Date: Tue, 25 Feb 2025 22:38:03 +0000
Message-ID: <384946.c2683451940@nixpkgs.nixlore.dev>
In-Reply-To: <384946@nixpkgs.nixlore.dev>
References: <384946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384946#issuecomment-2683451940
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced on `pkgsCross.aarch64-multiplatform.libqmi` at `x86_64-linux` as:

`$ nix build --no-link -f. pkgsCross.aarch64-multiplatform.libqmi -L` output (many lines of `.xml` lookup failures):
```
$ nix build --no-link -f. pkgsCross.aarch64-multiplatform.libqmi -L
...
libqmi-aarch64-unknown-linux-gnu> ERROR: Error in gtkdoc helper script:
libqmi-aarch64-unknown-linux-gnu> ERROR: ['/nix/store/rzqi1rvrmmyb8dyjx6igzja1dply69nj-gtk-doc-1.34.0/bin/gtkdoc-mkhtml', '--path=/build/source/docs/reference/libqmi-glib:/build/source/build/docs/reference/libqmi-glib', 'libqmi-glib', '../libqmi-glib-docs.xml'] failed with status 6
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-dms.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:69: element include: XInclude error : could not load ../xml/qmi-client-dms.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-dms-event-report.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:73: element include: XInclude error : could not load ../xml/qmi-indication-dms-event-report.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-reset.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:77: element include: XInclude error : could not load ../xml/qmi-message-dms-reset.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-set-event-report.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:78: element include: XInclude error : could not load ../xml/qmi-message-dms-set-event-report.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-capabilities.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:79: element include: XInclude error : could not load ../xml/qmi-message-dms-get-capabilities.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-manufacturer.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:80: element include: XInclude error : could not load ../xml/qmi-message-dms-get-manufacturer.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-model.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:81: element include: XInclude error : could not load ../xml/qmi-message-dms-get-model.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-revision.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:82: element include: XInclude error : could not load ../xml/qmi-message-dms-get-revision.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-msisdn.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:83: element include: XInclude error : could not load ../xml/qmi-message-dms-get-msisdn.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-ids.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:84: element include: XInclude error : could not load ../xml/qmi-message-dms-get-ids.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-power-state.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:85: element include: XInclude error : could not load ../xml/qmi-message-dms-get-power-state.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-uim-set-pin-protection.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:86: element include: XInclude error : could not load ../xml/qmi-message-dms-uim-set-pin-protection.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-uim-verify-pin.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:87: element include: XInclude error : could not load ../xml/qmi-message-dms-uim-verify-pin.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-uim-unblock-pin.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:88: element include: XInclude error : could not load ../xml/qmi-message-dms-uim-unblock-pin.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-uim-change-pin.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:89: element include: XInclude error : could not load ../xml/qmi-message-dms-uim-change-pin.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-uim-get-pin-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:90: element include: XInclude error : could not load ../xml/qmi-message-dms-uim-get-pin-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-hardware-revision.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:91: element include: XInclude error : could not load ../xml/qmi-message-dms-get-hardware-revision.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-operating-mode.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:92: element include: XInclude error : could not load ../xml/qmi-message-dms-get-operating-mode.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-set-operating-mode.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:93: element include: XInclude error : could not load ../xml/qmi-message-dms-set-operating-mode.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-time.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:94: element include: XInclude error : could not load ../xml/qmi-message-dms-get-time.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-prl-version.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:95: element include: XInclude error : could not load ../xml/qmi-message-dms-get-prl-version.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-activation-state.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:96: element include: XInclude error : could not load ../xml/qmi-message-dms-get-activation-state.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-activate-automatic.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:97: element include: XInclude error : could not load ../xml/qmi-message-dms-activate-automatic.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-activate-manual.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:98: element include: XInclude error : could not load ../xml/qmi-message-dms-activate-manual.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-user-lock-state.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:99: element include: XInclude error : could not load ../xml/qmi-message-dms-get-user-lock-state.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-set-user-lock-state.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:100: element include: XInclude error : could not load ../xml/qmi-message-dms-set-user-lock-state.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-set-user-lock-code.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:101: element include: XInclude error : could not load ../xml/qmi-message-dms-set-user-lock-code.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-read-user-data.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:102: element include: XInclude error : could not load ../xml/qmi-message-dms-read-user-data.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-write-user-data.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:103: element include: XInclude error : could not load ../xml/qmi-message-dms-write-user-data.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-read-eri-file.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:104: element include: XInclude error : could not load ../xml/qmi-message-dms-read-eri-file.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-restore-factory-defaults.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:105: element include: XInclude error : could not load ../xml/qmi-message-dms-restore-factory-defaults.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-validate-service-programming-code.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:106: element include: XInclude error : could not load ../xml/qmi-message-dms-validate-service-programming-code.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-uim-get-iccid.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:107: element include: XInclude error : could not load ../xml/qmi-message-dms-uim-get-iccid.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-set-firmware-id.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:108: element include: XInclude error : could not load ../xml/qmi-message-dms-set-firmware-id.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-uim-get-ck-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:109: element include: XInclude error : could not load ../xml/qmi-message-dms-uim-get-ck-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-uim-set-ck-protection.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:110: element include: XInclude error : could not load ../xml/qmi-message-dms-uim-set-ck-protection.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-uim-unblock-ck.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:111: element include: XInclude error : could not load ../xml/qmi-message-dms-uim-unblock-ck.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-uim-get-imsi.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:112: element include: XInclude error : could not load ../xml/qmi-message-dms-uim-get-imsi.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-uim-get-state.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:113: element include: XInclude error : could not load ../xml/qmi-message-dms-uim-get-state.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-band-capabilities.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:114: element include: XInclude error : could not load ../xml/qmi-message-dms-get-band-capabilities.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-factory-sku.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:115: element include: XInclude error : could not load ../xml/qmi-message-dms-get-factory-sku.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-firmware-preference.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:116: element include: XInclude error : could not load ../xml/qmi-message-dms-get-firmware-preference.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-set-firmware-preference.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:117: element include: XInclude error : could not load ../xml/qmi-message-dms-set-firmware-preference.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-list-stored-images.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:118: element include: XInclude error : could not load ../xml/qmi-message-dms-list-stored-images.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-delete-stored-image.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:119: element include: XInclude error : could not load ../xml/qmi-message-dms-delete-stored-image.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-set-time.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:120: element include: XInclude error : could not load ../xml/qmi-message-dms-set-time.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-stored-image-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:121: element include: XInclude error : could not load ../xml/qmi-message-dms-get-stored-image-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-alt-net-config.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:122: element include: XInclude error : could not load ../xml/qmi-message-dms-get-alt-net-config.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-set-alt-net-config.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:123: element include: XInclude error : could not load ../xml/qmi-message-dms-set-alt-net-config.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-boot-image-download-mode.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:124: element include: XInclude error : could not load ../xml/qmi-message-dms-get-boot-image-download-mode.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-set-boot-image-download-mode.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:125: element include: XInclude error : could not load ../xml/qmi-message-dms-set-boot-image-download-mode.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-software-version.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:126: element include: XInclude error : could not load ../xml/qmi-message-dms-get-software-version.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-set-service-programming-code.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:127: element include: XInclude error : could not load ../xml/qmi-message-dms-set-service-programming-code.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-mac-address.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:128: element include: XInclude error : could not load ../xml/qmi-message-dms-get-mac-address.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-hp-change-device-mode.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:129: element include: XInclude error : could not load ../xml/qmi-message-dms-hp-change-device-mode.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-swi-get-current-firmware.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:130: element include: XInclude error : could not load ../xml/qmi-message-dms-swi-get-current-firmware.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-swi-get-usb-composition.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:131: element include: XInclude error : could not load ../xml/qmi-message-dms-swi-get-usb-composition.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-swi-set-usb-composition.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:132: element include: XInclude error : could not load ../xml/qmi-message-dms-swi-set-usb-composition.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-foxconn-get-firmware-version.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:133: element include: XInclude error : could not load ../xml/qmi-message-dms-foxconn-get-firmware-version.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-set-fcc-authentication.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:134: element include: XInclude error : could not load ../xml/qmi-message-dms-set-fcc-authentication.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-foxconn-change-device-mode.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:135: element include: XInclude error : could not load ../xml/qmi-message-dms-foxconn-change-device-mode.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-foxconn-set-fcc-authentication.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:136: element include: XInclude error : could not load ../xml/qmi-message-dms-foxconn-set-fcc-authentication.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-foxconn-set-fcc-authentication-v2.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:137: element include: XInclude error : could not load ../xml/qmi-message-dms-foxconn-set-fcc-authentication-v2.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dms-get-supported-messages.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:138: element include: XInclude error : could not load ../xml/qmi-message-dms-get-supported-messages.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-nas.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:144: element include: XInclude error : could not load ../xml/qmi-client-nas.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-nas-event-report.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:148: element include: XInclude error : could not load ../xml/qmi-indication-nas-event-report.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-nas-network-time.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:149: element include: XInclude error : could not load ../xml/qmi-indication-nas-network-time.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-nas-serving-system.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:150: element include: XInclude error : could not load ../xml/qmi-indication-nas-serving-system.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-nas-system-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:151: element include: XInclude error : could not load ../xml/qmi-indication-nas-system-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-nas-signal-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:152: element include: XInclude error : could not load ../xml/qmi-indication-nas-signal-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-nas-operator-name.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:153: element include: XInclude error : could not load ../xml/qmi-indication-nas-operator-name.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-nas-network-reject.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:154: element include: XInclude error : could not load ../xml/qmi-indication-nas-network-reject.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-reset.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:158: element include: XInclude error : could not load ../xml/qmi-message-nas-reset.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-set-event-report.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:159: element include: XInclude error : could not load ../xml/qmi-message-nas-set-event-report.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-register-indications.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:160: element include: XInclude error : could not load ../xml/qmi-message-nas-register-indications.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-get-signal-strength.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:161: element include: XInclude error : could not load ../xml/qmi-message-nas-get-signal-strength.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-network-scan.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:162: element include: XInclude error : could not load ../xml/qmi-message-nas-network-scan.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-initiate-network-register.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:163: element include: XInclude error : could not load ../xml/qmi-message-nas-initiate-network-register.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-attach-detach.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:164: element include: XInclude error : could not load ../xml/qmi-message-nas-attach-detach.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-get-serving-system.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:165: element include: XInclude error : could not load ../xml/qmi-message-nas-get-serving-system.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-get-home-network.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:166: element include: XInclude error : could not load ../xml/qmi-message-nas-get-home-network.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-get-preferred-networks.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:167: element include: XInclude error : could not load ../xml/qmi-message-nas-get-preferred-networks.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-set-preferred-networks.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:168: element include: XInclude error : could not load ../xml/qmi-message-nas-set-preferred-networks.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-set-technology-preference.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:169: element include: XInclude error : could not load ../xml/qmi-message-nas-set-technology-preference.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-get-technology-preference.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:170: element include: XInclude error : could not load ../xml/qmi-message-nas-get-technology-preference.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-get-rf-band-information.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:171: element include: XInclude error : could not load ../xml/qmi-message-nas-get-rf-band-information.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-set-system-selection-preference.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:172: element include: XInclude error : could not load ../xml/qmi-message-nas-set-system-selection-preference.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-get-system-selection-preference.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:173: element include: XInclude error : could not load ../xml/qmi-message-nas-get-system-selection-preference.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-get-system-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:174: element include: XInclude error : could not load ../xml/qmi-message-nas-get-system-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-get-signal-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:175: element include: XInclude error : could not load ../xml/qmi-message-nas-get-signal-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-config-signal-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:176: element include: XInclude error : could not load ../xml/qmi-message-nas-config-signal-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-config-signal-info-v2.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:177: element include: XInclude error : could not load ../xml/qmi-message-nas-config-signal-info-v2.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-force-network-search.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:178: element include: XInclude error : could not load ../xml/qmi-message-nas-force-network-search.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-get-cdma-position-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:179: element include: XInclude error : could not load ../xml/qmi-message-nas-get-cdma-position-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-get-tx-rx-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:180: element include: XInclude error : could not load ../xml/qmi-message-nas-get-tx-rx-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-get-cell-location-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:181: element include: XInclude error : could not load ../xml/qmi-message-nas-get-cell-location-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-get-supported-messages.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:182: element include: XInclude error : could not load ../xml/qmi-message-nas-get-supported-messages.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-get-lte-cphy-ca-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:183: element include: XInclude error : could not load ../xml/qmi-message-nas-get-lte-cphy-ca-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-get-operator-name.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:184: element include: XInclude error : could not load ../xml/qmi-message-nas-get-operator-name.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-get-plmn-name.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:185: element include: XInclude error : could not load ../xml/qmi-message-nas-get-plmn-name.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-swi-get-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:186: element include: XInclude error : could not load ../xml/qmi-message-nas-swi-get-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-nas-get-drx.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:187: element include: XInclude error : could not load ../xml/qmi-message-nas-get-drx.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-wds.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:193: element include: XInclude error : could not load ../xml/qmi-client-wds.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-wds-event-report.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:197: element include: XInclude error : could not load ../xml/qmi-indication-wds-event-report.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-wds-packet-service-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:198: element include: XInclude error : could not load ../xml/qmi-indication-wds-packet-service-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-wds-set-lte-attach-pdn-list.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:199: element include: XInclude error : could not load ../xml/qmi-indication-wds-set-lte-attach-pdn-list.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-wds-extended-ip-config.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:200: element include: XInclude error : could not load ../xml/qmi-indication-wds-extended-ip-config.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-wds-profile-changed.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:201: element include: XInclude error : could not load ../xml/qmi-indication-wds-profile-changed.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-reset.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:205: element include: XInclude error : could not load ../xml/qmi-message-wds-reset.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-set-event-report.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:206: element include: XInclude error : could not load ../xml/qmi-message-wds-set-event-report.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-start-network.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:207: element include: XInclude error : could not load ../xml/qmi-message-wds-start-network.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-stop-network.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:208: element include: XInclude error : could not load ../xml/qmi-message-wds-stop-network.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-get-packet-service-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:209: element include: XInclude error : could not load ../xml/qmi-message-wds-get-packet-service-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-get-packet-statistics.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:210: element include: XInclude error : could not load ../xml/qmi-message-wds-get-packet-statistics.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-go-dormant.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:211: element include: XInclude error : could not load ../xml/qmi-message-wds-go-dormant.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-go-active.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:212: element include: XInclude error : could not load ../xml/qmi-message-wds-go-active.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-create-profile.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:213: element include: XInclude error : could not load ../xml/qmi-message-wds-create-profile.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-modify-profile.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:214: element include: XInclude error : could not load ../xml/qmi-message-wds-modify-profile.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-delete-profile.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:215: element include: XInclude error : could not load ../xml/qmi-message-wds-delete-profile.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-get-profile-list.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:216: element include: XInclude error : could not load ../xml/qmi-message-wds-get-profile-list.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-get-profile-settings.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:217: element include: XInclude error : could not load ../xml/qmi-message-wds-get-profile-settings.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-get-default-profile-number.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:218: element include: XInclude error : could not load ../xml/qmi-message-wds-get-default-profile-number.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-set-default-profile-number.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:219: element include: XInclude error : could not load ../xml/qmi-message-wds-set-default-profile-number.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-get-default-settings.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:220: element include: XInclude error : could not load ../xml/qmi-message-wds-get-default-settings.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-get-current-settings.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:221: element include: XInclude error : could not load ../xml/qmi-message-wds-get-current-settings.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-get-dormancy-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:222: element include: XInclude error : could not load ../xml/qmi-message-wds-get-dormancy-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-get-autoconnect-settings.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:223: element include: XInclude error : could not load ../xml/qmi-message-wds-get-autoconnect-settings.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-set-autoconnect-settings.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:224: element include: XInclude error : could not load ../xml/qmi-message-wds-set-autoconnect-settings.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-get-data-bearer-technology.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:225: element include: XInclude error : could not load ../xml/qmi-message-wds-get-data-bearer-technology.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-get-current-data-bearer-technology.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:226: element include: XInclude error : could not load ../xml/qmi-message-wds-get-current-data-bearer-technology.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-set-ip-family.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:227: element include: XInclude error : could not load ../xml/qmi-message-wds-set-ip-family.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-get-supported-messages.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:228: element include: XInclude error : could not load ../xml/qmi-message-wds-get-supported-messages.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-get-pdn-throttle-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:229: element include: XInclude error : could not load ../xml/qmi-message-wds-get-pdn-throttle-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-get-lte-attach-parameters.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:230: element include: XInclude error : could not load ../xml/qmi-message-wds-get-lte-attach-parameters.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-get-max-lte-attach-pdn-number.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:231: element include: XInclude error : could not load ../xml/qmi-message-wds-get-max-lte-attach-pdn-number.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-get-lte-attach-pdn-list.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:232: element include: XInclude error : could not load ../xml/qmi-message-wds-get-lte-attach-pdn-list.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-set-lte-attach-pdn-list.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:233: element include: XInclude error : could not load ../xml/qmi-message-wds-set-lte-attach-pdn-list.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-bind-data-port.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:234: element include: XInclude error : could not load ../xml/qmi-message-wds-bind-data-port.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-bind-mux-data-port.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:235: element include: XInclude error : could not load ../xml/qmi-message-wds-bind-mux-data-port.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-get-channel-rates.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:236: element include: XInclude error : could not load ../xml/qmi-message-wds-get-channel-rates.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-swi-create-profile-indexed.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:237: element include: XInclude error : could not load ../xml/qmi-message-wds-swi-create-profile-indexed.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-indication-register.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:238: element include: XInclude error : could not load ../xml/qmi-message-wds-indication-register.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wds-configure-profile-event-list.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:239: element include: XInclude error : could not load ../xml/qmi-message-wds-configure-profile-event-list.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-wms.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:245: element include: XInclude error : could not load ../xml/qmi-client-wms.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-wms-event-report.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:249: element include: XInclude error : could not load ../xml/qmi-indication-wms-event-report.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-wms-smsc-address.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:250: element include: XInclude error : could not load ../xml/qmi-indication-wms-smsc-address.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wms-reset.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:254: element include: XInclude error : could not load ../xml/qmi-message-wms-reset.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wms-set-event-report.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:255: element include: XInclude error : could not load ../xml/qmi-message-wms-set-event-report.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wms-raw-send.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:256: element include: XInclude error : could not load ../xml/qmi-message-wms-raw-send.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wms-raw-write.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:257: element include: XInclude error : could not load ../xml/qmi-message-wms-raw-write.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wms-raw-read.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:258: element include: XInclude error : could not load ../xml/qmi-message-wms-raw-read.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wms-modify-tag.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:259: element include: XInclude error : could not load ../xml/qmi-message-wms-modify-tag.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wms-delete.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:260: element include: XInclude error : could not load ../xml/qmi-message-wms-delete.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wms-get-message-protocol.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:261: element include: XInclude error : could not load ../xml/qmi-message-wms-get-message-protocol.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wms-list-messages.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:262: element include: XInclude error : could not load ../xml/qmi-message-wms-list-messages.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wms-set-routes.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:263: element include: XInclude error : could not load ../xml/qmi-message-wms-set-routes.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wms-get-routes.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:264: element include: XInclude error : could not load ../xml/qmi-message-wms-get-routes.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wms-send-ack.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:265: element include: XInclude error : could not load ../xml/qmi-message-wms-send-ack.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wms-send-from-memory-storage.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:266: element include: XInclude error : could not load ../xml/qmi-message-wms-send-from-memory-storage.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wms-get-supported-messages.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:267: element include: XInclude error : could not load ../xml/qmi-message-wms-get-supported-messages.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-pdc.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:273: element include: XInclude error : could not load ../xml/qmi-client-pdc.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-pdc-activate-config.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:277: element include: XInclude error : could not load ../xml/qmi-indication-pdc-activate-config.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-pdc-deactivate-config.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:278: element include: XInclude error : could not load ../xml/qmi-indication-pdc-deactivate-config.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-pdc-get-config-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:279: element include: XInclude error : could not load ../xml/qmi-indication-pdc-get-config-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-pdc-get-selected-config.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:280: element include: XInclude error : could not load ../xml/qmi-indication-pdc-get-selected-config.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-pdc-list-configs.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:281: element include: XInclude error : could not load ../xml/qmi-indication-pdc-list-configs.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-pdc-load-config.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:282: element include: XInclude error : could not load ../xml/qmi-indication-pdc-load-config.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-pdc-set-selected-config.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:283: element include: XInclude error : could not load ../xml/qmi-indication-pdc-set-selected-config.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-pdc-refresh.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:284: element include: XInclude error : could not load ../xml/qmi-indication-pdc-refresh.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pdc-reset.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:288: element include: XInclude error : could not load ../xml/qmi-message-pdc-reset.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pdc-register.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:289: element include: XInclude error : could not load ../xml/qmi-message-pdc-register.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pdc-config-change.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:290: element include: XInclude error : could not load ../xml/qmi-message-pdc-config-change.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pdc-get-selected-config.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:291: element include: XInclude error : could not load ../xml/qmi-message-pdc-get-selected-config.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pdc-set-selected-config.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:292: element include: XInclude error : could not load ../xml/qmi-message-pdc-set-selected-config.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pdc-list-configs.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:293: element include: XInclude error : could not load ../xml/qmi-message-pdc-list-configs.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pdc-delete-config.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:294: element include: XInclude error : could not load ../xml/qmi-message-pdc-delete-config.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pdc-load-config.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:295: element include: XInclude error : could not load ../xml/qmi-message-pdc-load-config.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pdc-activate-config.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:296: element include: XInclude error : could not load ../xml/qmi-message-pdc-activate-config.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pdc-get-config-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:297: element include: XInclude error : could not load ../xml/qmi-message-pdc-get-config-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pdc-get-config-limits.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:298: element include: XInclude error : could not load ../xml/qmi-message-pdc-get-config-limits.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pdc-get-default-config-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:299: element include: XInclude error : could not load ../xml/qmi-message-pdc-get-default-config-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pdc-deactivate-config.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:300: element include: XInclude error : could not load ../xml/qmi-message-pdc-deactivate-config.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-pds.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:306: element include: XInclude error : could not load ../xml/qmi-client-pds.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-pds-event-report.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:310: element include: XInclude error : could not load ../xml/qmi-indication-pds-event-report.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-pds-gps-ready.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:311: element include: XInclude error : could not load ../xml/qmi-indication-pds-gps-ready.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pds-reset.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:315: element include: XInclude error : could not load ../xml/qmi-message-pds-reset.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pds-set-event-report.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:316: element include: XInclude error : could not load ../xml/qmi-message-pds-set-event-report.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pds-get-gps-service-state.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:317: element include: XInclude error : could not load ../xml/qmi-message-pds-get-gps-service-state.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pds-set-gps-service-state.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:318: element include: XInclude error : could not load ../xml/qmi-message-pds-set-gps-service-state.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pds-get-auto-tracking-state.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:319: element include: XInclude error : could not load ../xml/qmi-message-pds-get-auto-tracking-state.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pds-set-auto-tracking-state.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:320: element include: XInclude error : could not load ../xml/qmi-message-pds-set-auto-tracking-state.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pds-get-default-tracking-session.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:321: element include: XInclude error : could not load ../xml/qmi-message-pds-get-default-tracking-session.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pds-set-default-tracking-session.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:322: element include: XInclude error : could not load ../xml/qmi-message-pds-set-default-tracking-session.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pds-get-agps-config.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:323: element include: XInclude error : could not load ../xml/qmi-message-pds-get-agps-config.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pds-set-agps-config.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:324: element include: XInclude error : could not load ../xml/qmi-message-pds-set-agps-config.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-pbm.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:330: element include: XInclude error : could not load ../xml/qmi-client-pbm.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pbm-indication-register.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:334: element include: XInclude error : could not load ../xml/qmi-message-pbm-indication-register.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pbm-get-capabilities.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:335: element include: XInclude error : could not load ../xml/qmi-message-pbm-get-capabilities.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-pbm-get-all-capabilities.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:336: element include: XInclude error : could not load ../xml/qmi-message-pbm-get-all-capabilities.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-uim.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:342: element include: XInclude error : could not load ../xml/qmi-client-uim.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-uim-card-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:346: element include: XInclude error : could not load ../xml/qmi-indication-uim-card-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-uim-slot-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:347: element include: XInclude error : could not load ../xml/qmi-indication-uim-slot-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-uim-refresh.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:348: element include: XInclude error : could not load ../xml/qmi-indication-uim-refresh.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-reset.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:352: element include: XInclude error : could not load ../xml/qmi-message-uim-reset.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-register-events.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:353: element include: XInclude error : could not load ../xml/qmi-message-uim-register-events.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-set-pin-protection.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:354: element include: XInclude error : could not load ../xml/qmi-message-uim-set-pin-protection.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-verify-pin.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:355: element include: XInclude error : could not load ../xml/qmi-message-uim-verify-pin.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-unblock-pin.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:356: element include: XInclude error : could not load ../xml/qmi-message-uim-unblock-pin.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-change-pin.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:357: element include: XInclude error : could not load ../xml/qmi-message-uim-change-pin.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-read-transparent.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:358: element include: XInclude error : could not load ../xml/qmi-message-uim-read-transparent.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-read-record.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:359: element include: XInclude error : could not load ../xml/qmi-message-uim-read-record.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-get-file-attributes.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:360: element include: XInclude error : could not load ../xml/qmi-message-uim-get-file-attributes.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-get-card-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:361: element include: XInclude error : could not load ../xml/qmi-message-uim-get-card-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-get-supported-messages.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:362: element include: XInclude error : could not load ../xml/qmi-message-uim-get-supported-messages.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-power-off-sim.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:363: element include: XInclude error : could not load ../xml/qmi-message-uim-power-off-sim.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-power-on-sim.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:364: element include: XInclude error : could not load ../xml/qmi-message-uim-power-on-sim.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-change-provisioning-session.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:365: element include: XInclude error : could not load ../xml/qmi-message-uim-change-provisioning-session.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-depersonalization.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:366: element include: XInclude error : could not load ../xml/qmi-message-uim-depersonalization.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-get-configuration.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:367: element include: XInclude error : could not load ../xml/qmi-message-uim-get-configuration.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-switch-slot.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:368: element include: XInclude error : could not load ../xml/qmi-message-uim-switch-slot.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-get-slot-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:369: element include: XInclude error : could not load ../xml/qmi-message-uim-get-slot-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-refresh-register.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:370: element include: XInclude error : could not load ../xml/qmi-message-uim-refresh-register.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-refresh-register-all.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:371: element include: XInclude error : could not load ../xml/qmi-message-uim-refresh-register-all.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-refresh-complete.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:372: element include: XInclude error : could not load ../xml/qmi-message-uim-refresh-complete.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-uim-remote-unlock.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:373: element include: XInclude error : could not load ../xml/qmi-message-uim-remote-unlock.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-oma.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:379: element include: XInclude error : could not load ../xml/qmi-client-oma.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-oma-event-report.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:383: element include: XInclude error : could not load ../xml/qmi-indication-oma-event-report.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-oma-reset.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:387: element include: XInclude error : could not load ../xml/qmi-message-oma-reset.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-oma-set-event-report.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:388: element include: XInclude error : could not load ../xml/qmi-message-oma-set-event-report.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-oma-start-session.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:389: element include: XInclude error : could not load ../xml/qmi-message-oma-start-session.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-oma-cancel-session.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:390: element include: XInclude error : could not load ../xml/qmi-message-oma-cancel-session.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-oma-get-session-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:391: element include: XInclude error : could not load ../xml/qmi-message-oma-get-session-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-oma-send-selection.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:392: element include: XInclude error : could not load ../xml/qmi-message-oma-send-selection.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-oma-get-feature-setting.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:393: element include: XInclude error : could not load ../xml/qmi-message-oma-get-feature-setting.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-oma-set-feature-setting.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:394: element include: XInclude error : could not load ../xml/qmi-message-oma-set-feature-setting.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-wda.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:400: element include: XInclude error : could not load ../xml/qmi-client-wda.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wda-set-data-format.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:404: element include: XInclude error : could not load ../xml/qmi-message-wda-set-data-format.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wda-get-data-format.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:405: element include: XInclude error : could not load ../xml/qmi-message-wda-get-data-format.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-wda-get-supported-messages.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:406: element include: XInclude error : could not load ../xml/qmi-message-wda-get-supported-messages.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-voice.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:412: element include: XInclude error : could not load ../xml/qmi-client-voice.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-voice-all-call-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:416: element include: XInclude error : could not load ../xml/qmi-indication-voice-all-call-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-voice-supplementary-service.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:417: element include: XInclude error : could not load ../xml/qmi-indication-voice-supplementary-service.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-voice-release-ussd.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:418: element include: XInclude error : could not load ../xml/qmi-indication-voice-release-ussd.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-voice-ussd.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:419: element include: XInclude error : could not load ../xml/qmi-indication-voice-ussd.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-voice-originate-ussd-no-wait.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:420: element include: XInclude error : could not load ../xml/qmi-indication-voice-originate-ussd-no-wait.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-voice-indication-register.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:424: element include: XInclude error : could not load ../xml/qmi-message-voice-indication-register.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-voice-dial-call.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:425: element include: XInclude error : could not load ../xml/qmi-message-voice-dial-call.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-voice-end-call.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:426: element include: XInclude error : could not load ../xml/qmi-message-voice-end-call.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-voice-answer-call.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:427: element include: XInclude error : could not load ../xml/qmi-message-voice-answer-call.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-voice-get-config.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:428: element include: XInclude error : could not load ../xml/qmi-message-voice-get-config.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-voice-get-supported-messages.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:429: element include: XInclude error : could not load ../xml/qmi-message-voice-get-supported-messages.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-voice-manage-calls.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:430: element include: XInclude error : could not load ../xml/qmi-message-voice-manage-calls.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-voice-set-supplementary-service.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:431: element include: XInclude error : could not load ../xml/qmi-message-voice-set-supplementary-service.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-voice-get-call-waiting.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:432: element include: XInclude error : could not load ../xml/qmi-message-voice-get-call-waiting.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-voice-originate-ussd.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:433: element include: XInclude error : could not load ../xml/qmi-message-voice-originate-ussd.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-voice-answer-ussd.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:434: element include: XInclude error : could not load ../xml/qmi-message-voice-answer-ussd.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-voice-cancel-ussd.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:435: element include: XInclude error : could not load ../xml/qmi-message-voice-cancel-ussd.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-voice-originate-ussd-no-wait.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:436: element include: XInclude error : could not load ../xml/qmi-message-voice-originate-ussd-no-wait.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-voice-get-all-call-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:437: element include: XInclude error : could not load ../xml/qmi-message-voice-get-all-call-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-voice-burst-dtmf.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:438: element include: XInclude error : could not load ../xml/qmi-message-voice-burst-dtmf.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-voice-start-continuous-dtmf.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:439: element include: XInclude error : could not load ../xml/qmi-message-voice-start-continuous-dtmf.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-voice-stop-continuous-dtmf.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:440: element include: XInclude error : could not load ../xml/qmi-message-voice-stop-continuous-dtmf.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-loc.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:446: element include: XInclude error : could not load ../xml/qmi-client-loc.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-loc-position-report.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:450: element include: XInclude error : could not load ../xml/qmi-indication-loc-position-report.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-loc-nmea.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:451: element include: XInclude error : could not load ../xml/qmi-indication-loc-nmea.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-loc-gnss-sv-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:452: element include: XInclude error : could not load ../xml/qmi-indication-loc-gnss-sv-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-loc-engine-state.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:453: element include: XInclude error : could not load ../xml/qmi-indication-loc-engine-state.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-loc-fix-recurrence-type.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:454: element include: XInclude error : could not load ../xml/qmi-indication-loc-fix-recurrence-type.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-loc-get-operation-mode.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:455: element include: XInclude error : could not load ../xml/qmi-indication-loc-get-operation-mode.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-loc-set-operation-mode.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:456: element include: XInclude error : could not load ../xml/qmi-indication-loc-set-operation-mode.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-loc-get-engine-lock.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:457: element include: XInclude error : could not load ../xml/qmi-indication-loc-get-engine-lock.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-loc-set-engine-lock.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:458: element include: XInclude error : could not load ../xml/qmi-indication-loc-set-engine-lock.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-loc-set-nmea-types.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:459: element include: XInclude error : could not load ../xml/qmi-indication-loc-set-nmea-types.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-loc-get-nmea-types.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:460: element include: XInclude error : could not load ../xml/qmi-indication-loc-get-nmea-types.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-loc-set-server.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:461: element include: XInclude error : could not load ../xml/qmi-indication-loc-set-server.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-loc-get-server.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:462: element include: XInclude error : could not load ../xml/qmi-indication-loc-get-server.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-loc-inject-predicted-orbits-data.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:463: element include: XInclude error : could not load ../xml/qmi-indication-loc-inject-predicted-orbits-data.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-loc-get-predicted-orbits-data-source.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:464: element include: XInclude error : could not load ../xml/qmi-indication-loc-get-predicted-orbits-data-source.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-loc-delete-assistance-data.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:465: element include: XInclude error : could not load ../xml/qmi-indication-loc-delete-assistance-data.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-loc-inject-xtra-data.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:466: element include: XInclude error : could not load ../xml/qmi-indication-loc-inject-xtra-data.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-loc-start.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:470: element include: XInclude error : could not load ../xml/qmi-message-loc-start.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-loc-stop.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:471: element include: XInclude error : could not load ../xml/qmi-message-loc-stop.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-loc-register-events.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:472: element include: XInclude error : could not load ../xml/qmi-message-loc-register-events.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-loc-get-operation-mode.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:473: element include: XInclude error : could not load ../xml/qmi-message-loc-get-operation-mode.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-loc-set-operation-mode.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:474: element include: XInclude error : could not load ../xml/qmi-message-loc-set-operation-mode.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-loc-get-engine-lock.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:475: element include: XInclude error : could not load ../xml/qmi-message-loc-get-engine-lock.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-loc-set-engine-lock.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:476: element include: XInclude error : could not load ../xml/qmi-message-loc-set-engine-lock.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-loc-set-nmea-types.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:477: element include: XInclude error : could not load ../xml/qmi-message-loc-set-nmea-types.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-loc-get-nmea-types.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:478: element include: XInclude error : could not load ../xml/qmi-message-loc-get-nmea-types.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-loc-set-server.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:479: element include: XInclude error : could not load ../xml/qmi-message-loc-set-server.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-loc-get-server.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:480: element include: XInclude error : could not load ../xml/qmi-message-loc-get-server.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-loc-inject-predicted-orbits-data.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:481: element include: XInclude error : could not load ../xml/qmi-message-loc-inject-predicted-orbits-data.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-loc-get-predicted-orbits-data-source.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:482: element include: XInclude error : could not load ../xml/qmi-message-loc-get-predicted-orbits-data-source.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-loc-delete-assistance-data.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:483: element include: XInclude error : could not load ../xml/qmi-message-loc-delete-assistance-data.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-loc-inject-xtra-data.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:484: element include: XInclude error : could not load ../xml/qmi-message-loc-inject-xtra-data.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-qos.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:490: element include: XInclude error : could not load ../xml/qmi-client-qos.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-qos-flow-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:494: element include: XInclude error : could not load ../xml/qmi-indication-qos-flow-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-qos-network-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:495: element include: XInclude error : could not load ../xml/qmi-indication-qos-network-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-qos-reset.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:499: element include: XInclude error : could not load ../xml/qmi-message-qos-reset.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-qos-get-flow-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:500: element include: XInclude error : could not load ../xml/qmi-message-qos-get-flow-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-qos-get-network-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:501: element include: XInclude error : could not load ../xml/qmi-message-qos-get-network-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-qos-swi-read-data-stats.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:502: element include: XInclude error : could not load ../xml/qmi-message-qos-swi-read-data-stats.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-gas.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:508: element include: XInclude error : could not load ../xml/qmi-client-gas.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-gas-dms-set-usb-composition.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:512: element include: XInclude error : could not load ../xml/qmi-message-gas-dms-set-usb-composition.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-gas-dms-get-usb-composition.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:513: element include: XInclude error : could not load ../xml/qmi-message-gas-dms-get-usb-composition.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-gas-dms-get-firmware-list.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:514: element include: XInclude error : could not load ../xml/qmi-message-gas-dms-get-firmware-list.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-gas-dms-set-active-firmware.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:515: element include: XInclude error : could not load ../xml/qmi-message-gas-dms-set-active-firmware.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-gms.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:521: element include: XInclude error : could not load ../xml/qmi-client-gms.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-gms-test-set-value.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:524: element include: XInclude error : could not load ../xml/qmi-message-gms-test-set-value.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-gms-test-get-value.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:525: element include: XInclude error : could not load ../xml/qmi-message-gms-test-get-value.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-dsd.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:531: element include: XInclude error : could not load ../xml/qmi-client-dsd.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-dsd-system-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:535: element include: XInclude error : could not load ../xml/qmi-indication-dsd-system-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dsd-get-system-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:539: element include: XInclude error : could not load ../xml/qmi-message-dsd-get-system-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dsd-system-status-change.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:540: element include: XInclude error : could not load ../xml/qmi-message-dsd-system-status-change.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dsd-get-apn-info.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:541: element include: XInclude error : could not load ../xml/qmi-message-dsd-get-apn-info.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dsd-set-apn-type.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:542: element include: XInclude error : could not load ../xml/qmi-message-dsd-set-apn-type.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-sar.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:548: element include: XInclude error : could not load ../xml/qmi-client-sar.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-sar-rf-set-state.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:552: element include: XInclude error : could not load ../xml/qmi-message-sar-rf-set-state.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-sar-rf-get-state.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:553: element include: XInclude error : could not load ../xml/qmi-message-sar-rf-get-state.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-dpm.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:559: element include: XInclude error : could not load ../xml/qmi-client-dpm.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dpm-open-port.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:562: element include: XInclude error : could not load ../xml/qmi-message-dpm-open-port.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-dpm-close-port.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:563: element include: XInclude error : could not load ../xml/qmi-message-dpm-close-port.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-fox.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:569: element include: XInclude error : could not load ../xml/qmi-client-fox.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-fox-get-firmware-version.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:573: element include: XInclude error : could not load ../xml/qmi-message-fox-get-firmware-version.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-atr.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:579: element include: XInclude error : could not load ../xml/qmi-client-atr.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-atr-received.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:582: element include: XInclude error : could not load ../xml/qmi-indication-atr-received.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-atr-send.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:586: element include: XInclude error : could not load ../xml/qmi-message-atr-send.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-imsp.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:592: element include: XInclude error : could not load ../xml/qmi-client-imsp.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-imsp-get-enabler-state.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:596: element include: XInclude error : could not load ../xml/qmi-message-imsp-get-enabler-state.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-imsa.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:602: element include: XInclude error : could not load ../xml/qmi-client-imsa.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-imsa-get-ims-registration-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:606: element include: XInclude error : could not load ../xml/qmi-message-imsa-get-ims-registration-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-imsa-get-ims-services-status.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:607: element include: XInclude error : could not load ../xml/qmi-message-imsa-get-ims-services-status.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-ims.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:613: element include: XInclude error : could not load ../xml/qmi-client-ims.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-ims-get-ims-services-enabled-setting.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:616: element include: XInclude error : could not load ../xml/qmi-message-ims-get-ims-services-enabled-setting.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-client-ssc.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:622: element include: XInclude error : could not load ../xml/qmi-client-ssc.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-ssc-report-small.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:626: element include: XInclude error : could not load ../xml/qmi-indication-ssc-report-small.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-indication-ssc-report-large.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:627: element include: XInclude error : could not load ../xml/qmi-indication-ssc-report-large.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> warning: failed to load external entity "../xml/qmi-message-ssc-control.xml"
libqmi-aarch64-unknown-linux-gnu> ../libqmi-glib-docs.xml:631: element include: XInclude error : could not load ../xml/qmi-message-ssc-control.xml, and no fallback was found
libqmi-aarch64-unknown-linux-gnu> --- stderr ---
libqmi-aarch64-unknown-linux-gnu> FAILED: install script '/nix/store/lxfiv4rqwv2q1svgpb47jy1wja9v2hdq-meson-1.7.0/bin/meson --internal gtkdoc --sourcedir=/build/source --builddir=/build/source/build --subdir=docs/reference/libqmi-glib --headerdirs=/build/source/src/libqmi-glib/generated/.@@/build/source/build/src/libqmi-glib/generated/.@@/build/source/src/libqmi-glib/.@@/build/source/build/src/libqmi-glib/. --mainfile=libqmi-glib-docs.xml --modulename=libqmi-glib --moduleversion= --mode=auto --gtkdoc-scan=/nix/store/rzqi1rvrmmyb8dyjx6igzja1dply69nj-gtk-doc-1.34.0/bin/gtkdoc-scan --gtkdoc-scangobj=/nix/store/rzqi1rvrmmyb8dyjx6igzja1dply69nj-gtk-doc-1.34.0/bin/gtkdoc-scangobj --gtkdoc-mkdb=/nix/store/rzqi1rvrmmyb8dyjx6igzja1dply69nj-gtk-doc-1.34.0/bin/gtkdoc-mkdb --gtkdoc-mkhtml=/nix/store/rzqi1rvrmmyb8dyjx6igzja1dply69nj-gtk-doc-1.34.0/bin/gtkdoc-mkhtml --gtkdoc-fixxref=/nix/store/rzqi1rvrmmyb8dyjx6igzja1dply69nj-gtk-doc-1.34.0/bin/gtkdoc-fixxref --namespace=qmi --run=/nix/store/2fvnp9pa14gaj84jic8jhgglphckskpq-qemu-user-9.2.0/bin/qemu-aarch64 --htmlargs= --scanargs=--rebuild-types@@--deprecated-guards="QMI_DISABLE_DEPRECATED" --scanobjsargs= --gobjects-types-file=/build/source/docs/reference/libqmi-glib/libqmi-glib.types --fixxrefargs=--html-dir=/nix/store/4vnvg5ll7nsy34yffs5fbc3fydwzn8hs-libqmi-aarch64-unknown-linux-gnu-1.34.0/share/gtk-doc/html/libqmi-glib@@--extra-dir=/nix/store/49v9flcp9y3r319rm1aa43bscxg4mjcr-glib-aarch64-unknown-linux-gnu-2.82.4/share/gtk-doc/html/glib@@--extra-dir=/nix/store/49v9flcp9y3r319rm1aa43bscxg4mjcr-glib-aarch64-unknown-linux-gnu-2.82.4/share/gtk-doc/html/gio --mkdbargs= --html-assets= --content-files=/build/source/build/docs/reference/libqmi-glib/libqmi-glib-sections.txt@@/build/source/build/docs/reference/libqmi-glib/version.xml --expand-content-files= --ignore-headers=qmi-ctl.h@@qmi-endpoint.h@@qmi-endpoint-mbim.h@@qmi-endpoint-qmux.h@@qmi-endpoint-qrtr.h@@qmi-enums-private.h@@qmi-enum-types-private.h@@qmi-file.h@@qmi-flag-types-private.h@@qmi-helpers.h@@qmi-net-port-manager.h@@qmi-net-port-manager-rmnet.h@@qmi-net-port-manager-qmiwwan.h@@test-fixture.h@@test-port-context.h@@if_link_rmnet.h --installdir= --cc=aarch64-unknown-linux-gnu-gcc --ld=aarch64-unknown-linux-gnu-gcc --cflags=-DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_56 -DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_2_56 -DGLIB_DISABLE_DEPRECATION_WARNINGS -I/nix/store/379f21860w5lg4h064hn16a91wsjyrg5-glib-aarch64-unknown-linux-gnu-2.82.4-dev/include/glib-2.0 -I/nix/store/49v9flcp9y3r319rm1aa43bscxg4mjcr-glib-aarch64-unknown-linux-gnu-2.82.4/lib/glib-2.0/include -I/nix/store/379f21860w5lg4h064hn16a91wsjyrg5-glib-aarch64-unknown-linux-gnu-2.82.4-dev/include -I/nix/store/bgcadg3jinmdgp1q1d5yqs0jh5grawxp-libqrtr-glib-aarch64-unknown-linux-gnu-1.2.2-dev/include/libqrtr-glib -I/nix/store/379f21860w5lg4h064hn16a91wsjyrg5-glib-aarch64-unknown-linux-gnu-2.82.4-dev/include/gio-unix-2.0 -I/nix/store/4bv2p14rvhdzjf72sklyzxil6jgsxa5v-libmbim-aarch64-unknown-linux-gnu-1.30.0-dev/include/libmbim-glib -I/build/source/src/libqmi-glib/. -I/build/source/build/src/libqmi-glib/. -I/build/source/src/libqmi-glib/generated/. -I/build/source/build/src/libqmi-glib/generated/. -I/build/source/. -I/build/source/build/. -DHAVE_CONFIG_H -Wno-unused-parameter -Wno-cast-function-type -Wno-packed --ldflags=-L/build/source/build/src/libqmi-glib -Wl,-rpath,/build/source/build/src/libqmi-glib -lqmi-glib -L/nix/store/49v9flcp9y3r319rm1aa43bscxg4mjcr-glib-aarch64-unknown-linux-gnu-2.82.4/lib -lglib-2.0 -lgio-2.0 -lgobject-2.0 -L/nix/store/rr82ixfm63933lp8nl61sj96mjla9qya-libqrtr-glib-aarch64-unknown-linux-gnu-1.2.2/lib -lqrtr-glib -L/nix/store/ffjnr723iijw6f0s05c5s14dij17mk35-libmbim-aarch64-unknown-linux-gnu-1.30.0/lib -lmbim-glib' failed with exit code 1.
```
