From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.fiber: unstable-2023-02-28 -> 3.7.0
Date: Fri, 17 Nov 2023 20:38:22 +0000
Message-ID: <268060.c1817074619@nixpkgs.nixlore.dev>
In-Reply-To: <268060@nixpkgs.nixlore.dev>
References: <268060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268060#issuecomment-1817074619
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests tend to fail. It seems to be an issue with the test-suite, though.

~~~
--- fiber/test/fiber_tests.ml   2023-11-17 20:21:34.267584276 +0000
+++ fiber/test/fiber_tests.ml.corrected 2023-11-17 20:21:35.627614126 +0000
@@ -675,7 +675,7 @@
   (* Check that the number of live words keeps on increasing because we are
      leaking memory: *)
   test ~pred:( < ) ~iter_function:naive_stream_parallel_iter;
-  [%expect {| [ 52; 115; 745; 7045 ] |}];
+  [%expect {| [ 48; 111; 741; 7041 ] |}];
   test ~pred:( = ) ~iter_function:Fiber.Stream.In.parallel_iter;
   [%expect {| [ 43; 43; 43; 43 ] |}]
 ~~~
