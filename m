From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib/cli: add comment clarifying behavior
Date: Mon, 13 Jan 2025 01:10:38 +0000
Message-ID: <373332.patch.032647e967c0@nixpkgs.nixlore.dev>
In-Reply-To: <373332@nixpkgs.nixlore.dev>
References: <373332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373332/commits/032647e967c0b5d15fceb6a1746e6731202f2d9e
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It wasn't clear to me why `toGNUCommandLine` would take an input like
this `foo = "bar"`, and turn it into `[ "foo" "bar" ]`. I implemented
a change to this, only to realize that this behavior is actually for
`toGNUCommandLineShell`. It uses `lib.escapeShellArgs`, which treats
the input `[ "--foo" "bar" ]` and `[ "--foo bar" ]` differently. The
comment will hopefully prevent others from going down the same rabbit
hole that I did.
---
 lib/cli.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/cli.nix b/lib/cli.nix
index 947e9a69dcce..c4182a7351c7 100644
--- a/lib/cli.nix
+++ b/lib/cli.nix
@@ -137,6 +137,7 @@ rec {
         in
         if v == null then
           [ ]
+        # We need the option and its value in different list elements, to play nice with `lib.escapeShellArgs`
         else if optionValueSeparator == null then
           [
             (mkOptionName k)
