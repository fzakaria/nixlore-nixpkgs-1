From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kargo: 1.3.2 -> 1.4.0
Date: Sat, 05 Apr 2025 16:51:15 +0000
Message-ID: <396351.c2780952938@nixpkgs.nixlore.dev>
In-Reply-To: <396351@nixpkgs.nixlore.dev>
References: <396351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396351#issuecomment-2780952938
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, after applying the following patch:
```
diff --git i/pkgs/by-name/ka/kargo/package.nix w/pkgs/by-name/ka/kargo/package.nix
index de85110bf3d3..cb74557dc06a 100644
--- i/pkgs/by-name/ka/kargo/package.nix
+++ w/pkgs/by-name/ka/kargo/package.nix
@@ -26,7 +26,7 @@ buildGoModule rec {

   ldflags =
     let
-      package_url = "github.com/akuity/kargo/internal/version";
+      package_url = "github.com/akuity/kargo/pkg/x/version";
     in
     [
       "-s"
```

...`nix-build -A kargo.passthru.tests` pass.
