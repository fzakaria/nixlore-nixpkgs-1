From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 9.0.3 -> 10.0.0
Date: Sat, 18 Jan 2025 16:11:05 +0000
Message-ID: <374668.r2560467898@nixpkgs.nixlore.dev>
In-Reply-To: <374668@nixpkgs.nixlore.dev>
References: <374668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374668#pullrequestreview-2560467898
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No upstream changes that require adjustments on our side :)

But we could use this opportunity to remove the no longer existing `dsa-1024` test from our skip list:

```diff
diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index 2a851e523d54..658ab61c0d67 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -119,8 +119,6 @@ buildGoModule rec {
   checkFlags =
     let
       skippedTests = [
-        "Test_SSHParsePublicKey/dsa-1024/SSHKeygen" # dsa-1024 is deprecated in openssh and requires opting-in at compile time
-        "Test_calcFingerprint/dsa-1024/SSHKeygen" # dsa-1024 is deprecated in openssh and requires opting-in at compile time
         "TestPassword" # requires network: api.pwnedpasswords.com
         "TestCaptcha" # requires network: hcaptcha.com
         "TestDNSUpdate" # requires network: release.forgejo.org
```

but we can also just defer this to another PR.

The test no longer exists as of [`9.0.0`](https://codeberg.org/forgejo/forgejo/pulls/4827) and [`7.0.7`](https://codeberg.org/forgejo/forgejo/pulls/4833).

That was a while ago, so this is arguably anything but urgent.

Either way, thanks for opening the PR.
I've been very busy lately^^

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
