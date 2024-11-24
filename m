From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyobjc-core: init at 10.3.1
Date: Sun, 24 Nov 2024 19:31:03 +0000
Message-ID: <358063.c2496186555@nixpkgs.nixlore.dev>
In-Reply-To: <358063@nixpkgs.nixlore.dev>
References: <358063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358063#issuecomment-2496186555
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Droppping this back to a draft for a bit.

* Unittest segfaults during discovery in the sandbox, but building outside the sandbox leaves us open to non-determinate builds based on the host system. 
* Turns out that pytest should work (no use of the `load_tests` protocol after all) but pytest isn't recognizing what it finds as unittest-derived and thus not patching appropriately. ("no `runtest` method"). 

I'm looking into three options:
1. Use unittest for discovery and pytest for running. ~~Still need to handle the segfault.~~
2. ~~Look into why tests aren't being recognized as unittest via pytest~~
3. ~~Investigate an upstream patch that cleans up dependency on the long-deprecated unittest.comand.test.~~ It wasn't any help.
