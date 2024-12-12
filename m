From: "abysssol" <abysssol@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ollama: add allowed device for WSL compatibility
Date: Thu, 12 Dec 2024 08:17:32 +0000
Message-ID: <364507.patch.04d175b54a0e@nixpkgs.nixlore.dev>
In-Reply-To: <364507@nixpkgs.nixlore.dev>
References: <364507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364507/commits/04d175b54a0eb82c751ce9016930d496e9f4b492
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ollama.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index f9d151927995..b26d5b37002d 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -224,6 +224,8 @@ in
             # ROCm
             "char-drm"
             "char-kfd"
+            # WSL (Windows Subsystem for Linux)
+            "/dev/dxg"
           ];
           DevicePolicy = "closed";
           LockPersonality = true;
