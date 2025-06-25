From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] triforce-lv2: refactor package; add myself as maintainer
Date: Wed, 25 Jun 2025 18:05:08 +0000
Message-ID: <419729.c3005691099@nixpkgs.nixlore.dev>
In-Reply-To: <419729@nixpkgs.nixlore.dev>
References: <419729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419729#issuecomment-3005691099
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking your suggestion, I reverted the `stdenvNoCC` proposal and just used a `postInstall` phase to work-around the Makefile entirely. Thank you for reviewing btw I learned a lot.

Would it be worthwhile to disable tests since there are none? 

```diff
 
   cargoHash = "sha256-2FC6wlFJkQryA/bcjF0GjrMQVb8hlUY+muFqPqShWss=";
 
+  # There are no cargo tests
+  doCheck = false;
+
   postInstall = ''
     install -Dm644 triforce.ttl -t $out/lib/lv2/triforce.lv2/
     install -Dm644 manifest.ttl -t $out/lib/lv2/triforce.lv2/
```

Also there is a `performance-test:` recipe within the Makefile but that would require building triforce again to run `examples/performance_test.rs` I think that would just be better solved by upstream transferring that to cargo tests and using a in-rust benchmarking library or equivalent that doesn't have to pull an external dep.

Also just confirm with me to remove `with lib;` and I'll do it right away.
