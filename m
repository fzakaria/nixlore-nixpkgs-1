From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poutine: mark as broken on darwin
Date: Mon, 19 May 2025 17:28:28 +0000
Message-ID: <408803.patch.f6d2a400a0ab@nixpkgs.nixlore.dev>
In-Reply-To: <408803@nixpkgs.nixlore.dev>
References: <408803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408803/commits/f6d2a400a0ab68d15391ba73d3e1ff0df3054f64
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poutine/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/poutine/package.nix b/pkgs/by-name/po/poutine/package.nix
index 1f26e7836301..7dec487e37a2 100644
--- a/pkgs/by-name/po/poutine/package.nix
+++ b/pkgs/by-name/po/poutine/package.nix
@@ -40,5 +40,6 @@ buildGoModule rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
     mainProgram = "poutine";
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
