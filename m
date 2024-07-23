From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gradle.fetchDeps,shattered-pixel-dungeon}: fix eval on Nix 2.3.18
Date: Tue, 23 Jul 2024 23:17:18 +0000
Message-ID: <329212.c2246459968@nixpkgs.nixlore.dev>
In-Reply-To: <329212@nixpkgs.nixlore.dev>
References: <329212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329212#issuecomment-2246459968
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the rebuild is because of the following:
```patch
--- a.json	2024-07-24 06:14:53.288998420 +0700
+++ b.json	2024-07-24 06:14:56.910078145 +0700
@@ -541,7 +541,7 @@
     "hash": "sha256-5e/PA5zZCWiMIB3FR5sUT9bwHw5AJSt/xefS4bXAeZA="
   },
   "https://repo.maven.apache.org/maven2/commons-codec/commons-codec/maven-metadata.xml": {
-    "text": "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<metadata modelVersion=\"1.1.0\">\n  <groupId>commons-codec</groupId>\n  <artifactId>commons-codec</artifactId>\n  <versioning>\n    <latest>1.17.0</latest>\n    <release>1.17.0</release>\n    <versions>\n      <version>1.11</version>\n      <version>1.17.0</version>\n      <version>1.3</version>\n      <version>1.9</version>\n    </versions>\n    <lastUpdated>20240427124755</lastUpdated>\n  </versioning>\n</metadata>\n"
+    "text": "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<metadata modelVersion=\"1.1.0\">\n  <groupId>commons-codec</groupId>\n  <artifactId>commons-codec</artifactId>\n  <versioning>\n    <latest>1.17.0</latest>\n    <release>1.17.0</release>\n    <versions>\n      <version>1.3</version>\n      <version>1.9</version>\n      <version>1.11</version>\n      <version>1.17.0</version>\n    </versions>\n    <lastUpdated>20240427124755</lastUpdated>\n  </versioning>\n</metadata>\n"
   },
   "https://repo.maven.apache.org/maven2/commons-collections/commons-collections/3.2.2/commons-collections-3.2.2.jar": {
     "hash": "sha256-7urpF5FxRKaKdB1MDf9mqlxcX9hVk/8he87T/Iyng7g="
```
which is more correct, so LGTM (nit: the diff could be made smaller by inlining the compare function)
