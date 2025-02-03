From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-container-registry: Add workaround for failing upstream tests
Date: Mon, 03 Feb 2025 15:23:34 +0000
Message-ID: <379093.c2631317023@nixpkgs.nixlore.dev>
In-Reply-To: <379093@nixpkgs.nixlore.dev>
References: <379093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379093#issuecomment-2631317023
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now fails with: 
```
--- FAIL: TestFilesystemDriverSuite/TestListUnprefixed (0.00s)
        testsuites.go:680:
                Error Trace:    /build/source/registry/storage/driver/testsuites/testsuites.go:680
                    Error:          Received unexpected error:
                                    filesystem: mkdir /var: permission denied
             Test:           TestFilesystemDriverSuite/TestListUnprefixed
FAIL
FAIL        github.com/docker/distribution/registry/storage/driver/filesystem       44.549s
FAIL
```

Theoretically the variable `REGISTRY_STORAGE_FILESYSTEM_ROOTDIRECTORY` is supported during runtime. `config/filesystem.yml` is also a place where this can be configured during runtime.

Unfortunately it's a `constant`, so not easy to tweak for the tests. The test theoretically setups a TempDir, somehow there are still attempts to create `/var/lib/registry` unfortunately.

```go
func TestFilesystemDriverSuite(t *testing.T) {
        root := t.TempDir()
```

```patch
diff --git a/registry/storage/driver/filesystem/driver.go b/registry/storage/driver/filesystem/driver.go
index 63d963168..822d42b60 100644
--- a/registry/storage/driver/filesystem/driver.go
+++ b/registry/storage/driver/filesystem/driver.go
@@ -20,7 +20,7 @@ import (
 
 const (
 	driverName           = "filesystem"
-	defaultRootDirectory = "/var/lib/registry"
+	defaultRootDirectory = "./tmp-registry-test-ignored"
 	defaultMaxThreads    = uint64(100)
 
 	// minThreads is the minimum value for the maxthreads configuration
```
