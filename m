From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: expose `lib.cli` namespace to `lib`
Date: Sat, 28 Oct 2023 13:44:44 +0000
Message-ID: <263969.patch.fdfcb4f8363c@nixpkgs.nixlore.dev>
In-Reply-To: <263969@nixpkgs.nixlore.dev>
References: <263969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263969/commits/fdfcb4f8363c3b51c8fb8a27db5a1682272ddabb
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/default.nix b/lib/default.nix
index fe737a125e68..09953e7252bd 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -149,6 +149,7 @@ let
       isOptionType mkOptionType;
     inherit (self.asserts)
       assertMsg assertOneOf;
+    inherit (self.cli) toGNUCommandLineShell toGNUCommandLine;
     inherit (self.debug) traceIf traceVal traceValFn
       traceSeq traceSeqN traceValSeq
       traceValSeqFn traceValSeqN traceValSeqNFn traceFnSeqN
