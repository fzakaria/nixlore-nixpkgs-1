From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.32.2 -> 0.33.0
Date: Wed, 13 Mar 2024 17:27:28 +0000
Message-ID: <295539.c1995088974@nixpkgs.nixlore.dev>
In-Reply-To: <295539@nixpkgs.nixlore.dev>
References: <295539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295539#issuecomment-1995088974
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, something has changed in the tests. Can you please update your commit with:

```diff
   passthru = {
-    tests.test = nixosTests.terminal-emulators.kitty;
+    tests = lib.mkIf stdenv.isLinux {
+      default = nixosTests.terminal-emulators.kitty;
+    };
     updateScript = nix-update-script {};
   };
```
