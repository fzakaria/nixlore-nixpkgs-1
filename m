From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: fix script startup with python > 3.11 on darwin, modernize a little
Date: Fri, 28 Feb 2025 14:03:28 +0000
Message-ID: <385356.rc1975467388@nixpkgs.nixlore.dev>
In-Reply-To: <385356.rc1974321639@nixpkgs.nixlore.dev>
References: <385356@nixpkgs.nixlore.dev> <385356.rc1974321639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385356#discussion_r1975467388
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

:-(

```diff
diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
index 047f3f0c7acd..2b464088b063 100644
--- a/pkgs/tools/networking/vpn-slice/default.nix
+++ b/pkgs/tools/networking/vpn-slice/default.nix
@@ -32,10 +32,13 @@ buildPythonApplication rec {
         --replace "'/sbin/iptables'" "'${iptables}/bin/iptables'"
     '';
 
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
   propagatedBuildInputs = with python3Packages; [
     setproctitle
     dnspython
-    setuptools
   ];
 
   doCheck = false;
```

Does in fact not work. To be more precise, it does build (also with buildInputs and other places) but then doesn't start.

I don't get why setuptools is only used on startup, while from my python knowledge, it should only be a build-input. But that is quite possibly explained if I understand the way the nix python integration works better.
