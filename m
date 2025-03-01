From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: fix script startup with python > 3.11 on darwin, modernize a little
Date: Sat, 01 Mar 2025 12:05:29 +0000
Message-ID: <385356.rc1976395390@nixpkgs.nixlore.dev>
In-Reply-To: <385356.rc1974321639@nixpkgs.nixlore.dev>
References: <385356@nixpkgs.nixlore.dev> <385356.rc1974321639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385356#discussion_r1976395390
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
> @@ -35,6 +35,7 @@ buildPythonApplication rec {
>    propagatedBuildInputs = with python3Packages; [
>      setproctitle
>      dnspython
> +    setuptools

```diff
diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
index 047f3f0c7acd..4551d5fd212f 100644
--- a/pkgs/tools/networking/vpn-slice/default.nix
+++ b/pkgs/tools/networking/vpn-slice/default.nix
@@ -32,10 +32,15 @@ buildPythonApplication rec {
         --replace "'/sbin/iptables'" "'${iptables}/bin/iptables'"
     '';
 
+  pyproject = true;
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
   propagatedBuildInputs = with python3Packages; [
     setproctitle
     dnspython
-    setuptools
+    # setuptools
   ];
 
   doCheck = false;
```

This also doesn't work. @SuperSandro2000 can you perhaps point me to some documentation that explains how this is supposed to work? The Nixpkgs documentation is a bit terse on details for me.
