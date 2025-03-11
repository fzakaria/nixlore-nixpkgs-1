From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: manga-tui: cannot update to 0.6.0 due to tests failing in Nix sandbox
Date: Tue, 11 Mar 2025 06:12:53 +0000
Message-ID: <388897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388897
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Mainly a tracking issue for myself, [manga-tui](https://github.com/josueBarretogit/manga-tui)'s latest version doesn't build in nixpkgs so I can't open an update PR. I think it requires network access during tests which obviously doesn't work in the sandbox. May need to work with upstream to fix or disable tests.

### Steps to reproduce

Update `manga-tui` to `0.6.0` (and corresponding hashes).

Try `nix build .#manga-tui`.

### Expected behaviour

Package should build and all tests should pass.

### Screenshots

_No response_

### Relevant log output

```console
manga-tui 0 -> 1
attrpath: manga-tui
Checking auto update branch...
[version] 
[version] generic version rewriter does not support multiple hashes
[rustCrateVersion] 
[rustCrateVersion] skipping because derivation has updateScript
[golangModuleVersion] 
[golangModuleVersion] Not a buildGoModule package with vendorSha256 or vendorHash
[npmDepsVersion] 
[npmDepsVersion] No npmDepsHash
[updateScript] 
[updateScript] Success
[updateScript] this derivation will be built:
  /nix/store/d93axmry4c7snpw9l22f529qbp8svwv8-packages.json.drv
building '/nix/store/d93axmry4c7snpw9l22f529qbp8svwv8-packages.json.drv'...

Going to be running update for following packages:
 - manga-tui-0.5.0

Press Enter key to continue...
Running update for:
 - manga-tui-0.5.0: UPDATING ...
 - manga-tui-0.5.0: DONE.

Packages updated!

Diff after rewrites:
diff --git a/pkgs/by-name/ma/manga-tui/package.nix b/pkgs/by-name/ma/manga-tui/package.nix
index 13a2f1bc2747..e1c7a10d848d 100644
--- a/pkgs/by-name/ma/manga-tui/package.nix
+++ b/pkgs/by-name/ma/manga-tui/package.nix
@@ -11,7 +11,7 @@
   nix-update-script,
 }:
 let
-  version = "0.5.0";
+  version = "0.6.0";
 in
 rustPlatform.buildRustPackage {
   pname = "manga-tui";
@@ -21,11 +21,11 @@ rustPlatform.buildRustPackage {
     owner = "josueBarretogit";
     repo = "manga-tui";
     rev = "v${version}";
-    hash = "sha256-kmJrr1Gi1z9v2gkFmvcCAtBST+AkofVJSxyvAFnUZKQ=";
+    hash = "sha256-L5KZaBJDG0z6NUGPJfbOkKCp1xQEzqfJ9GREx189VqU=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-YtRNMjip/KSWQYQh6Ye14b56u+DcK8WKE1nFK2zSWtM=";
+  cargoHash = "sha256-gmG/gDozYizwjcm3SGs2m8oLiuWp6oxJPOB3FlHfW+4=";
 
   nativeBuildInputs = [ pkg-config ];
 

No auto update branch exists
Received ExitFailure 1 when running
Raw command: nix-build --option sandbox true --arg config "{ allowBroken = true; allowUnfree = true; allowAliases = false; }" --arg overlays "[ ]" -A manga-tui
nix build failed.
    backend::manga_provider::mangadex::test::get_latest_chapters
    backend::manga_provider::mangadex::test::get_manga_chapters
    backend::manga_provider::mangadex::test::get_manga_page
    backend::manga_provider::mangadex::test::get_popular_mangas
    backend::manga_provider::mangadex::test::get_recently_added_mangadex
    backend::manga_provider::mangadex::test::get_tags_mangadex
    backend::manga_provider::mangadex::test::it_search_mangas
    backend::manga_provider::mangadex::test::it_searches_all_chapters_in_sequence
    backend::manga_provider::mangadex::test::search_author_and_artist_mangadex
    backend::manga_provider::manganato::tests::it_calls_image_endpoint
    backend::manga_provider::manganato::tests::it_gets_all_chapters
    backend::manga_provider::manganato::tests::it_gets_chapter_page
    backend::manga_provider::manganato::tests::it_gets_chapter_page_bookmarked
    backend::manga_provider::manganato::tests::it_gets_chapter_pages_with_url_and_extension
    backend::manga_provider::manganato::tests::it_gets_chapters_of_manga_paginated
    backend::manga_provider::manganato::tests::it_gets_latest_chapters_of_manga
    backend::manga_provider::manganato::tests::it_gets_manga_page
    backend::manga_provider::manganato::tests::it_gets_popular_manga
    backend::manga_provider::manganato::tests::it_searches_manga_with_search_term
    backend::release_notifier::tests::it_compares_latest_version_from_current_version
    backend::release_notifier::tests::it_get_latest_version_from_github
    backend::tracker::anilist::tests::anilist_checks_its_access_token_is_valid
    backend::tracker::anilist::tests::anilist_marks_manga_as_plan_to_read
    backend::tracker::anilist::tests::anilist_marks_manga_as_reading_with_chapter_and_volume_count
    backend::tracker::anilist::tests::anilist_searches_a_manga_by_its_title
    backend::tracker::anilist::tests::anilist_searches_a_manga_by_its_title_and_returns_none_if_not_found

test result: FAILED. 163 passed; 30 failed; 5 ignored; 0 measured; 0 filtered out; finished in 0.81s

[1m[31merror[0m[1m:[0m test failed, to rerun pass `--bin manga-tui`
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.12-asahi, NixOS, 25.05 (Warbler), 25.05.20250303.ba487db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source`

### Notify maintainers

@youwen5 @isabelroses 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388897
