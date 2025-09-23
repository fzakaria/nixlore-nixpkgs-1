From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Tue, 23 Sep 2025 06:22:45 +0000
Message-ID: <418848.c3322586877@nixpkgs.nixlore.dev>
In-Reply-To: <418848@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#issuecomment-3322586877
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry to come again with the same request, but there has been a bump upstream to ~`4.1.1`~ ~`4.1.2`~ `4.1.3 :see_no_evil: 

@Tiebe would you mind to update the PR, please?

---
It builds fine with this patch (rebased to master):
```diff
diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
index e904b757c058..56b42a1cec63 100644
--- a/pkgs/by-name/bi/bitfocus-companion/package.nix
+++ b/pkgs/by-name/bi/bitfocus-companion/package.nix
@@ -29,13 +29,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "bitfocus-companion";
-  version = "4.1.0";
+  version = "4.1.3";
 
   src = fetchFromGitHub {
     owner = "bitfocus";
     repo = "companion";
     tag = "v${version}";
-    hash = "sha256-tGvOIsFgfQfjf82dq+p3xKRXXFu44XXRFDK/db4hIcc=";
+    hash = "sha256-n32pE5WgmVTU4dCft9f8XFriJQ77FNjvDq6vhT0ilRg=;
   };
 
   passthru.updateScript = nix-update-script { };
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
 
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit src missingHashes;
-    hash = "sha256-He1utTa1v6l5JvB7X1KNsOkiz7MGvwuMj5sHC+Ef0OA=";
+    hash = "sha256-3i4910OlhXTLAgjITvGFRF8fBIIuzva+9ZaD7Z3bLgU=";
   };
 
   env = {

```

Though in a brief test running it from `result/bin/bitfocus-companion` I was not able to get some connections running, but that might as well be a "my-system-problem".
