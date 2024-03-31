From: "Daniel Sidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Sun, 31 Mar 2024 07:15:39 +0000
Message-ID: <300429.patch.c3f10d8083b2@nixpkgs.nixlore.dev>
In-Reply-To: <300429@nixpkgs.nixlore.dev>
References: <300429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300429/commits/c3f10d8083b2eb9f7d88f3e1983c3855d7e8b7f8
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Johannes Kirschbauer <hsjobeki+github@gmail.com>
---
 doc/build-helpers/fetchers.chapter.md | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index c42828aef8b1..6efe64281e82 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -160,7 +160,7 @@ Here are security considerations for this scenario:
 []{#fetchurl}
 ## `fetchurl` {#sec-pkgs-fetchers-fetchurl}
 
-`fetchurl` returns a derivation which downloads content from a given URL and stores the unaltered contents within the Nix store.
+`fetchurl` returns a [fixed-output derivation](https://nixos.org/manual/nix/stable/glossary.html#gloss-fixed-output-derivation) which downloads content from a given URL and stores the unaltered contents within the Nix store.
 
 It uses {manpage}`curl(1)` internally, and allows its behaviour to be modified by specifying a few attributes in the argument to `fetchurl` (see the documentation for attributes `curlOpts`, `curlOptsList`, and `netrcPhase`).
 
@@ -171,7 +171,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
 ### Inputs {#sec-pkgs-fetchers-fetchurl-inputs}
 
-`fetchurl` expects a single argument with the following attributes:
+`fetchurl` requires an attribute set with the following attributes:
 
 `url` (String; _optional_)
 : The URL to download from.
@@ -180,6 +180,8 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
   Either `url` or `urls` must be specified, but not both.
   :::
 
+  All URLs of the format [specified here](https://curl.se/docs/url-syntax.html#rfc-3986-plus) are supported.
+
   _Default value:_ `""`.
 
 `urls` (List of String; _optional_)
