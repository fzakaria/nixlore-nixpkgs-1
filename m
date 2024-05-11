From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Filebrowser service
Date: Sat, 11 May 2024 21:01:40 +0000
Message-ID: <306615.r2051257260@nixpkgs.nixlore.dev>
In-Reply-To: <306615@nixpkgs.nixlore.dev>
References: <306615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306615#pullrequestreview-2051257260
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add the following to the filebrowser package

At the top:
```diff
-{ buildGoModule, buildNpmPackage, fetchFromGitHub, lib }:
+{ buildGoModule, buildNpmPackage, fetchFromGitHub, lib, nixosTests }:
```
And in the lower `buildGoModule`
```diff
   passthru = {
     inherit frontend;
+    tests = {
+      filebrowser = nixosTests.filebrowser;
+    };
   };
```

This would have let the CI catch the other mistakes.
