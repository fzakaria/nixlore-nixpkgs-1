From: "jamesliberatii" <jamesliberatii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.cx-oracle fails to import
Date: Wed, 07 Aug 2024 13:20:13 +0000
Message-ID: <332998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332998
X-GitHub-Login: jamesliberatii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Importing `cx_Oracle` fails due to a missing symbol:
```
$ nix-shell -p python3Packages.cx-oracle
...
$ python -c 'import cx_Oracle'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ImportError: /nix/store/1xx0rjp0brxdqkc9qckkcfbgl7bw23k6-python3.11-cx-oracle-8.3.0/lib/python3.11/site-packages/cx_Oracle.cpython-311-x86_64-linux-gnu.so: undefined symbol: dpiConn_beginDistribTrans
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p python3Packages.cx-oracle
2. python -c 'import cx_Oracle'

### Expected behavior

`cx_Oracle` should import without failure

### Screenshots
N/A

### Additional context

`cx-oracle` is now deprecated in favour of `oracledb`. However, some python packages still rely on it. Unfortunately, it no longer works with odpic 5.0+, although it does build. Either cx-oracle needs to be fixed (Oracle are no longer maintaining it, but may accept a pull request... I've not tried) or it needs to be pinned to an older odpic.

The following patch will fix cx_Oracle:
```
diff --git a/src/cxoConnection.c b/src/cxoConnection.c
index b394993..29881cd 100644
--- a/src/cxoConnection.c
+++ b/src/cxoConnection.c
@@ -1000,6 +1000,7 @@ static PyObject *cxoConnection_begin(cxoConnection *conn, PyObject *args)
     Py_ssize_t transactionIdLength, branchIdLength;
     const char *transactionId, *branchId;
     int formatId, status;
+    dpiXid xid;
 
     // parse the arguments
     formatId = -1;
@@ -1015,8 +1016,12 @@ static PyObject *cxoConnection_begin(cxoConnection *conn, PyObject *args)
 
     // begin the distributed transaction
     Py_BEGIN_ALLOW_THREADS
-    status = dpiConn_beginDistribTrans(conn->handle, formatId, transactionId,
-            transactionIdLength, branchId, branchIdLength);
+    xid.formatId = formatId;
+    xid.globalTransactionId = transactionId;
+    xid.globalTransactionIdLength = strlen(transactionId);
+    xid.branchQualifier = branchId;
+    xid.branchQualifierLength = strlen(branchId);
+    status = dpiConn_tpcBegin(conn->handle, &xid, 0, DPI_TPC_BEGIN_NEW);
     Py_END_ALLOW_THREADS
     if (status < 0)
         return cxoError_raiseAndReturnNull();
@@ -1039,7 +1044,7 @@ static PyObject *cxoConnection_prepare(cxoConnection *conn, PyObject *args)
 
     // perform the prepare
     Py_BEGIN_ALLOW_THREADS
-    status = dpiConn_prepareDistribTrans(conn->handle, &commitNeeded);
+    status = dpiConn_tpcPrepare(conn->handle, NULL, &commitNeeded);
     Py_END_ALLOW_THREADS
     if (status < 0)
         return cxoError_raiseAndReturnNull();
```
I'm using this for now as I have a project which relies, simultaneously through different dependency chains, on both cx-oracle and oracledb.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.05 (Uakari), 24.05.3407.12bf09802d77`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(jamesr): `""`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332998
