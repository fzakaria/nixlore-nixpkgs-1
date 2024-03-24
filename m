From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] doc/testers: Make lycheeLinkCheck section more accessible
Date: Sun, 24 Mar 2024 15:50:04 +0000
Message-ID: <298665.patch.444f8bf6eba0@nixpkgs.nixlore.dev>
In-Reply-To: <298665@nixpkgs.nixlore.dev>
References: <298665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298665/commits/444f8bf6eba05a44912d85ea5007d183a9fe7885
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Explain the use case for audience who's new to the concept
- Be more explicit about what the return value "does"
---
 doc/build-helpers/testers.chapter.md | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index c81095c9bf4f..f338fc98c46c 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -38,15 +38,11 @@ passthru.tests.pkg-config = testers.hasPkgConfigModules {
 
 ## `lycheeLinkCheck` {#tester-lycheeLinkCheck}
 
-Check that internal hyperlinks are correct, using the [`lychee` package](https://search.nixos.org/packages?show=lychee&type=packages&query=lychee).
+Check a packaged static site's links with the [`lychee` package](https://search.nixos.org/packages?show=lychee&type=packages&query=lychee).
 
-When building the check, only an offline check is performed, so that network access is not required.
+You may use Nix to reproducibly build documentation sites and other static sites. Some packages will install documentation in their `out` or `doc` outputs, or maybe you have dedicated package where you've made your static site reproducible by running a generator (like [Hugo](https://gohugo.io/), or [mdBook](https://rust-lang.github.io/mdBook/)) in a derivation.
 
-If you'd like to run the check with network access, the returned attribute `online` can be invoked with [`nix run`](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-run) ([experimental](https://nixos.org/manual/nix/stable/contributing/experimental-features#xp-feature-nix-command)). For example:
-
-```shell
-nix run nixpkgs#lychee.tests.ok.online
-```
+If you have a static site that is buildable in Nix, you can use `lycheeLinkCheck` to check that the hyperlinks in your site are correct, and do so as part of your Nix workflow and CI.
 
 :::{.example #ex-lycheelinkcheck}
 
@@ -60,6 +56,20 @@ testers.lycheeLinkCheck {
 
 :::
 
+### Return value {#tester-lycheeLinkCheck-return}
+
+This tester produces a package that does not produce useful outputs, but only succeeds if the hyperlinks in your site are correct. The build log will list the broken links.
+
+You may use it in two modes:
+
+- Use the returned package directly, and the build process will check that internal hyperlinks are correct. This runs in the sandbox, so it will not check external hyperlinks, but it is quick and reliable.
+
+- Invoke the `.online` with [`nix run`](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-run) ([experimental](https://nixos.org/manual/nix/stable/contributing/experimental-features#xp-feature-nix-command)). This runs outside the sandbox, and check that bith internal and external hyperlinks are correct. Example:
+
+  ```shell
+  nix run nixpkgs#lychee.tests.ok.online
+  ```
+
 ### Parameters {#tester-lycheeLinkCheck-params}
 
 #### `site` (required) {#tester-lycheeLinkCheck-param-site}
