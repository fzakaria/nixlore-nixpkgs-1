From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: fix script startup with python > 3.11 on darwin, modernize a little
Date: Sun, 09 Mar 2025 15:29:03 +0000
Message-ID: <385356.c2708915787@nixpkgs.nixlore.dev>
In-Reply-To: <385356@nixpkgs.nixlore.dev>
References: <385356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385356#issuecomment-2708915787
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 

With 
```diff
diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
index 63bfe3067cfc..311f403c98bd 100644
--- a/pkgs/tools/networking/vpn-slice/default.nix
+++ b/pkgs/tools/networking/vpn-slice/default.nix
@@ -39,12 +39,12 @@ buildPythonApplication rec {
   # it should fail because it cannot write to /etc/hosts (good)
   # not with the package `distutils` missing (it internally falls
   # back from setuptools to distutils if setuptools is missing)
-  # build-system = with python3Packages; [
-  #  setuptools
-  # ];
+  build-system = with python3Packages; [
+    setuptools
+  ];
 
   dependencies = with python3Packages; [
-    setuptools
+    # setuptools
     setproctitle
     dnspython
   ];
```

```shell
❯ nix-build --attr vpn-slice
/nix/store/sgyp28j2vjyymw3jkjbx96i56iq8x7jy-vpn-slice-0.16.1
❯ result/bin/vpn-slice
No module named 'distutils'
# I have also tested using it in an actual vpn connection, same problem
```

with this `1dd3dfc1` commit, the result is:

```shell
❯ nix-build --attr vpn-slice
/nix/store/yya6i39vb8paxhwidww7dwv7xj5cihn1-vpn-slice-0.16.1
❯ result/bin/vpn-slice
WARNING: Couldn't configure hosts provider: Cannot read/write /etc/hosts
Aborting because providers for hosts are required; use --help for more information
```

Just to be sure, the vpn-slice script should build against python3.12

```shell
❯ head -1 /nix/store/yya6i39vb8paxhwidww7dwv7xj5cihn1-vpn-slice-0.16.1/bin/.vpn-slice-wrapped
#!/nix/store/wwqdmdr2f5wrjnsjs64bny8df471rh9b-python3-3.12.9/bin/python3.12
```
as older versions of python will still have `distutils` in the stdlib.
