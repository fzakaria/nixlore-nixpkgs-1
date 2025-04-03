From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.finetuning-scheduler: allow networking in darwin sandbox
Date: Thu, 03 Apr 2025 20:24:07 +0000
Message-ID: <395846.patch.e0d1ba392759@nixpkgs.nixlore.dev>
In-Reply-To: <395846@nixpkgs.nixlore.dev>
References: <395846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395846/commits/e0d1ba3927594447f2949d0d3c19d465c4ca9ff3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/finetuning-scheduler/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
index 3f98b37ed0b2..7ed20b6d9aa0 100644
--- a/pkgs/development/python-modules/finetuning-scheduler/default.nix
+++ b/pkgs/development/python-modules/finetuning-scheduler/default.nix
@@ -73,6 +73,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "finetuning_scheduler" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "PyTorch Lightning extension for foundation model experimentation with flexible fine-tuning schedules";
     homepage = "https://finetuning-scheduler.readthedocs.io";
