From: "ddz" <ddz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add libcbor to enable building nitro-enclave machine type
Date: Mon, 21 Apr 2025 12:38:19 +0000
Message-ID: <400365.c2818331939@nixpkgs.nixlore.dev>
In-Reply-To: <400365@nixpkgs.nixlore.dev>
References: <400365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400365#issuecomment-2818331939
X-GitHub-Login: ddz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg tests appear to have 2 benign, unrelated failures in `qemu:block / io-qcow2`, but tests are clean on two systems I tested manually:
```
Ok:                 882
Expected Fail:      0
Fail:               0
Unexpected Pass:    0
Skipped:            63
Timeout:            0
```

OfBorg neutral `qemu.passthru.tests` errors:
```
--- /build/qemu-9.2.2/tests/qemu-iotests/150.out.qcow2
+++ /build/qemu-9.2.2/build/scratch/qcow2-file-150/150.out.bad
@@ -7,5 +7,5 @@
 === Mapping non-sparse conversion ===
 Offset          Length          File
-0               0x100000        TEST_DIR/t.IMGFMT
+0               0x10000         TEST_DIR/t.IMGFMT
 *** done
(test program exited with status code 1)
```

```
--- /build/qemu-9.2.2/tests/qemu-iotests/244.out
+++ /build/qemu-9.2.2/build/scratch/qcow2-file-244/244.out.bad
@@ -94,10 +94,11 @@
 3 MiB, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
 No errors were found on the image.
-[{ "start": 0, "length": 2097152, "depth": 0, "present": true, "zero": false, "data": true, "compressed": false, "offset": 0},
+[{ "start": 0, "length": 1048576, "depth": 0, "present": true, "zero": true, "data": true, "compressed": false, "offset": 0},
+{ "start": 1048576, "length": 1048576, "depth": 0, "present": true, "zero": false, "data": true, "compressed": false, "offset": 1048576},
 { "start": 2097152, "length": 2097152, "depth": 0, "present": true, "zero": true, "data": false, "compressed": false},
 { "start": 4194304, "length": 2097152, "depth": 0, "present": true, "zero": true, "data": false, "compressed": false, "offset": 4194304},
-{ "start": 6291456, "length": 60817408, "depth": 0, "present": true, "zero": false, "data": true, "compressed": false, "offset": 6291456}]
+{ "start": 6291456, "length": 60817408, "depth": 0, "present": true, "zero": true, "data": true, "compressed": false, "offset": 6291456}]
 read 1048576/1048576 bytes at offset 0
 1 MiB, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
(test program exited with status code 1)
```
