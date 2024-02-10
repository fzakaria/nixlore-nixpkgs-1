From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: apply AUR patch that fixes build on GCC 13
Date: Sat, 10 Feb 2024 18:01:14 +0000
Message-ID: <283791.c1937083661@nixpkgs.nixlore.dev>
In-Reply-To: <283791@nixpkgs.nixlore.dev>
References: <283791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283791#issuecomment-1937083661
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aarch64-darwin [fails](https://logs.ofborg.org/?key=nixos/nixpkgs.283791&attempt_id=fd5ea2bb-0fb5-415f-9dff-55d30640d3b3) to build.

@a-n-n-a-l-e-e Do you know a good way on how to approach these failures? I see that the issue lies with two failing tests.
I don't have any darwin boxes I could use to easily run repeated tests to try and figure out what the cause might be. The log outputs don't seem very informative.

Instinctively, my first two questions regarding the failed tests would be if they are deterministic or flaky and whether the failures also happen with older GCC versions -- both of which are hard to check without a possibility to quickly trigger new builds.

Edit: And, as a sidenote, I have a hard time imagining that the test failures really are due to this patch, as it only includes one new header that whould've been pulled in transitively before GCC 13 anyway:
```
diff --git a/src/types.h b/src/types.h
index 50b0afec..776dcd9d 100644
--- a/src/types.h
+++ b/src/types.h
@@ -19,6 +19,7 @@
 
 #include <string>
 #include <vector>
+#include <cstdint>
 
 namespace au {
```
So, assuming these test failures aren't due to some flakyness: What would be the proper way to approach them? Mark the package as broken on darwin only?
