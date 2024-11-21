From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval: cancel previous run if new code is pushed
Date: Thu, 21 Nov 2024 20:43:12 +0000
Message-ID: <357990.patch.cb6b34207d86@nixpkgs.nixlore.dev>
In-Reply-To: <357990@nixpkgs.nixlore.dev>
References: <357990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357990/commits/cb6b34207d86d9d6c7a86195720cf0b83c0f960f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/eval.yml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 280ed141576c..00a22568c905 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -2,6 +2,11 @@ name: Eval
 
 on: pull_request_target
 
+# Cancel previous if someone pushed an update
+concurrency:
+  group: ${{ github.workflow }}-${{ github.event.pull_request.number || github.ref }}
+  cancel-in-progress: true
+
 permissions:
   contents: read
 
