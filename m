From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dulwich: disable flaky test file on high cores
Date: Fri, 26 Jan 2024 16:30:56 +0000
Message-ID: <284028.c1912344336@nixpkgs.nixlore.dev>
In-Reply-To: <284028@nixpkgs.nixlore.dev>
References: <284028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284028#issuecomment-1912344336
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is now another test failing:
```
> FAILED dulwich/tests/compat/test_client.py::DulwichTCPClientTest::test_send_pack_one_error - AssertionError: {b're[13 chars]ch': None, b'refs/heads/master': 'non-fast-f...
```

Fix on my machine:
```patch
diff --git a/pkgs/development/python-modules/dulwich/default.nix b/pkgs/development/python-modules/dulwich/default.nix
index 4ebc77cdf83f..46e0414a383f 100644
--- a/pkgs/development/python-modules/dulwich/default.nix
+++ b/pkgs/development/python-modules/dulwich/default.nix
@@ -76,6 +76,7 @@ buildPythonPackage rec {
     # dulwich.errors.HangupException: The remote server unexpectedly closed the connection.
     "test_fetch_empty_pack"
     "test_send_new_branch_empty_pack"
+    "test_send_pack_one_error"
   ];
 
   disabledTestPaths = [
```

I am not sure if these failures are completely deterministic or if they somehow depend on the number of cores. If the unit testing framework is not thread-safe then this always be prone to failure.
