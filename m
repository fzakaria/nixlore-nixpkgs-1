From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixpkgs-manual: reformat various term-definition
Date: Sun, 20 Apr 2025 18:26:17 +0000
Message-ID: <400369.patch.aa128760dfce@nixpkgs.nixlore.dev>
In-Reply-To: <400369@nixpkgs.nixlore.dev>
References: <400369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400369/commits/aa128760dfce5deabe61eb6a6c32ebd55d68453f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md                                 |  25 +-
 doc/build-helpers/fetchers.chapter.md         | 148 ++--
 .../images/binarycache.section.md             |   5 +-
 .../images/dockertools.section.md             | 316 ++++----
 doc/build-helpers/images/ocitools.section.md  |  25 +-
 .../images/portableservice.section.md         |  50 +-
 doc/build-helpers/special/fakenss.section.md  |  10 +-
 .../special/fhs-environments.section.md       |  28 +-
 doc/build-helpers/special/mkshell.section.md  |  12 +-
 doc/build-helpers/special/vm-tools.section.md |  21 +-
 doc/build-helpers/testers.chapter.md          |  95 ++-
 .../trivial-build-helpers.chapter.md          | 162 ++---
 doc/languages-frameworks/factor.section.md    |  40 +-
 doc/languages-frameworks/haskell.section.md   | 674 +++++++++---------
 .../javascript.section.md                     |  16 +-
 doc/languages-frameworks/octave.section.md    |  18 +-
 doc/languages-frameworks/python.section.md    |  20 +-
 doc/stdenv/cross-compilation.chapter.md       |  77 +-
 doc/stdenv/stdenv.chapter.md                  |   8 +-
 .../administration/boot-problems.section.md   |  40 +-
 .../development/building-parts.chapter.md     |  30 +-
 .../option-declarations.section.md            |  25 +-
 .../development/option-types.section.md       | 317 ++++----
 .../development/settings-options.section.md   |  74 +-
 .../writing-nixos-tests.section.md            |  75 +-
 .../manual/installation/installing.chapter.md |   4 +-
 26 files changed, 1043 insertions(+), 1272 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index cc7634b33044..f874933b54b5 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -148,11 +148,11 @@ Text for the example.
 For defining a group of terms:
 
 ```markdown
-pear
-:   green or yellow bulbous fruit
+- pear
+  : green or yellow bulbous fruit
 
-watermelon
-:   green fruit with red flesh
+- watermelon
+  : green fruit with red flesh
 ```
 
 ## Commit conventions
@@ -293,19 +293,16 @@ Description of what `callPackage` does.
 If something's special about `coolFunction`'s general argument handling, you can say so here.
 Otherwise, just describe the single argument or start the arguments' definition list without introduction.
 
-*`name`* (String)
+ - *`name`* (String)
+   : The name of the resulting image.
 
-: The name of the resulting image.
+ - *`config`* (Attribute set)
+   : Introduce the parameter. Maybe you have a test to make sure `{ }` is a sensible default; then you can say: these attributes are optional; `{ }` is a valid argument.
 
-*`config`* (Attribute set)
+ - `outputHash` (String; _optional_)
+   : A brief explanation including when and when not to pass this attribute.
 
-: Introduce the parameter. Maybe you have a test to make sure `{ }` is a sensible default; then you can say: these attributes are optional; `{ }` is a valid argument.
-
-  `outputHash` (String; _optional_)
-
-  : A brief explanation including when and when not to pass this attribute.
-
-  : _Default:_ the output path's hash.
+   _Default:_ the output path's hash.
 ```
 
 Checklist:
diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index 997f97f81bdb..28e0f9aad8d8 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -179,8 +179,8 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
 `fetchurl` requires an attribute set with the following attributes:
 
-`url` (String; _optional_)
-: The URL to download from.
+- `url` (String; _optional_)
+  : The URL to download from.
 
   :::{.note}
   Either `url` or `urls` must be specified, but not both.
@@ -190,8 +190,8 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
   _Default value:_ `""`.
 
-`urls` (List of String; _optional_)
-: A list of URLs, specifying download locations for the same content.
+- `urls` (List of String; _optional_)
+  : A list of URLs, specifying download locations for the same content.
   Each URL will be tried in order until one of them succeeds with some content or all of them fail.
   See [](#ex-fetchers-fetchurl-nixpkgs-version-multiple-urls) to understand how this attribute affects the behaviour of `fetchurl`.
 
@@ -201,8 +201,8 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
   _Default value:_ `[]`.
 
-`hash` (String; _optional_)
-: Hash of the derivation output of `fetchurl`, following the format for integrity metadata as defined by [SRI](https://www.w3.org/TR/SRI/).
+- `hash` (String; _optional_)
+  : Hash of the derivation output of `fetchurl`, following the format for integrity metadata as defined by [SRI](https://www.w3.org/TR/SRI/).
   For more information, see [](#chap-pkgs-fetchers-caveats).
 
   :::{.note}
@@ -213,8 +213,8 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
   _Default value:_ `""`.
 
-`outputHash` (String; _optional_)
-: Hash of the derivation output of `fetchurl` in the format expected by Nix.
+- `outputHash` (String; _optional_)
+  : Hash of the derivation output of `fetchurl` in the format expected by Nix.
   See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
 
   :::{.note}
@@ -225,8 +225,8 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
   _Default value:_ `""`.
 
-`outputHashAlgo` (String; _optional_)
-: Algorithm used to generate the value specified in `outputHash`.
+- `outputHashAlgo` (String; _optional_)
+  : Algorithm used to generate the value specified in `outputHash`.
   See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHashAlgo) for more information about the values it supports.
 
   :::{.note}
@@ -237,8 +237,8 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
   _Default value:_ `""`.
 
-`sha1` (String; _optional_)
-: SHA-1 hash of the derivation output of `fetchurl` in the format expected by Nix.
+- `sha1` (String; _optional_)
+  : SHA-1 hash of the derivation output of `fetchurl` in the format expected by Nix.
   See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
 
   :::{.note}
@@ -247,8 +247,8 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
   _Default value:_ `""`.
 
-`sha256` (String; _optional_)
-: SHA-256 hash of the derivation output of `fetchurl` in the format expected by Nix.
+- `sha256` (String; _optional_)
+  : SHA-256 hash of the derivation output of `fetchurl` in the format expected by Nix.
   See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
 
   :::{.note}
@@ -257,8 +257,8 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
   _Default value:_ `""`.
 
-`sha512` (String; _optional_)
-: SHA-512 hash of the derivation output of `fetchurl` in the format expected by Nix.
+- `sha512` (String; _optional_)
+  : SHA-512 hash of the derivation output of `fetchurl` in the format expected by Nix.
   See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
 
   :::{.note}
@@ -267,14 +267,14 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
   _Default value:_ `""`.
 
-`name` (String; _optional_)
-: The symbolic name of the downloaded file when saved in the Nix store.
+- `name` (String; _optional_)
+  : The symbolic name of the downloaded file when saved in the Nix store.
   See [the `fetchurl` overview](#sec-pkgs-fetchers-fetchurl) for details on how the name of the file is decided.
 
   _Default value:_ `""`.
 
-`pname` (String; _optional_)
-: A base name, which will be combined with `version` to form the symbolic name of the downloaded file when saved in the Nix store.
+- `pname` (String; _optional_)
+  : A base name, which will be combined with `version` to form the symbolic name of the downloaded file when saved in the Nix store.
   See [the `fetchurl` overview](#sec-pkgs-fetchers-fetchurl) for details on how the name of the file is decided.
 
   :::{.note}
@@ -283,27 +283,27 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
   _Default value:_ `""`.
 
-`version` (String; _optional_)
-: A version, which will be combined with `pname` to form the symbolic name of the downloaded file when saved in the Nix store.
+- `version` (String; _optional_)
+  : A version, which will be combined with `pname` to form the symbolic name of the downloaded file when saved in the Nix store.
   See [the `fetchurl` overview](#sec-pkgs-fetchers-fetchurl) for details on how the name of the file is decided.
 
   _Default value:_ `""`.
 
-`recursiveHash` (Boolean; _optional_) []{#sec-pkgs-fetchers-fetchurl-inputs-recursiveHash}
-: If set to `true`, will signal to Nix that the hash given to `fetchurl` was calculated using the `"recursive"` mode.
+- `recursiveHash` (Boolean; _optional_) []{#sec-pkgs-fetchers-fetchurl-inputs-recursiveHash}
+  : If set to `true`, will signal to Nix that the hash given to `fetchurl` was calculated using the `"recursive"` mode.
   See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHashMode) for more information about the existing modes.
 
   By default, `fetchurl` uses `"recursive"` mode when the `executable` attribute is set to `true`, so you don't need to specify `recursiveHash` in this case.
 
   _Default value:_ `false`.
 
-`executable` (Boolean; _optional_)
-: If `true`, sets the executable bit on the downloaded file.
+- `executable` (Boolean; _optional_)
+  : If `true`, sets the executable bit on the downloaded file.
 
   _Default value_: `false`.
 
-`downloadToTemp` (Boolean; _optional_) []{#sec-pkgs-fetchers-fetchurl-inputs-downloadToTemp}
-: If `true`, saves the downloaded file to a temporary location instead of the expected Nix store location.
+- `downloadToTemp` (Boolean; _optional_) []{#sec-pkgs-fetchers-fetchurl-inputs-downloadToTemp}
+  : If `true`, saves the downloaded file to a temporary location instead of the expected Nix store location.
   This is useful when used in conjunction with `postFetch` attribute, otherwise `fetchurl` will not produce any meaningful output.
 
   The location of the downloaded file will be set in the `$downloadedFile` variable, which should be used by the script in the `postFetch` attribute.
@@ -311,15 +311,15 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
   _Default value:_ `false`.
 
-`postFetch` (String; _optional_)
-: Script executed after the file has been downloaded successfully, and before `fetchurl` finishes running.
+- `postFetch` (String; _optional_)
+  : Script executed after the file has been downloaded successfully, and before `fetchurl` finishes running.
   Useful for post-processing, to check or transform the file in some way.
   See [](#ex-fetchers-fetchurl-nixpkgs-version-postfetch) to understand how to work with this attribute.
 
   _Default value:_ `""`.
 
-`netrcPhase` (String or Null; _optional_)
-: Script executed to create a {manpage}`netrc(5)` file to be used with {manpage}`curl(1)`.
+- `netrcPhase` (String or Null; _optional_)
+  : Script executed to create a {manpage}`netrc(5)` file to be used with {manpage}`curl(1)`.
   The script should create the `netrc` file (note that it does not begin with a ".") in the directory it's currently running in (`$PWD`).
 
   The script is executed during the setup done by `fetchurl` before it runs any of its code to download the specified content.
@@ -336,8 +336,8 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
   _Default value_: `null`.
 
-`netrcImpureEnvVars` (List of String; _optional_)
-: If specified, `fetchurl` will add these environment variable names to the list of [impure environment variables](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-impureEnvVars), which will be passed from the environment of the calling user to the builder running the `fetchurl` code.
+- `netrcImpureEnvVars` (List of String; _optional_)
+  : If specified, `fetchurl` will add these environment variable names to the list of [impure environment variables](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-impureEnvVars), which will be passed from the environment of the calling user to the builder running the `fetchurl` code.
 
   This is useful when used with `netrcPhase` to hide any secrets that are used in it, because the script in `netrcPhase` only needs to reference the environment variables with the secrets in them instead.
   However, note that these are called _impure_ variables for a reason:
@@ -345,46 +345,46 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
   _Default value:_ `[]`.
 
-`curlOpts` (String; _optional_)
-: If specified, this value will be appended to the invocation of {manpage}`curl(1)` when downloading the URL(s) given to `fetchurl`.
+- `curlOpts` (String; _optional_)
+  : If specified, this value will be appended to the invocation of {manpage}`curl(1)` when downloading the URL(s) given to `fetchurl`.
   Multiple arguments can be separated by spaces normally, but values with whitespaces will be interpreted as multiple arguments (instead of a single value), even if the value is escaped.
   See `curlOptsList` for a way to pass values with whitespaces in them.
 
   _Default value:_ `""`.
 
-`curlOptsList` (List of String; _optional_)
-: If specified, each element of this list will be passed as an argument to the invocation of {manpage}`curl(1)` when downloading the URL(s) given to `fetchurl`.
+- `curlOptsList` (List of String; _optional_)
+  : If specified, each element of this list will be passed as an argument to the invocation of {manpage}`curl(1)` when downloading the URL(s) given to `fetchurl`.
   This allows passing values that contain spaces, with no escaping needed.
 
   _Default value:_ `[]`.
 
-`showURLs` (Boolean; _optional_)
-: If set to `true`, this will stop `fetchurl` from downloading anything at all.
+- `showURLs` (Boolean; _optional_)
+  : If set to `true`, this will stop `fetchurl` from downloading anything at all.
   Instead, it will output a list of all the URLs it would've used to download the content (after resolving `mirror://` URLs, for example).
   This is useful for debugging.
 
   _Default value:_ `false`.
 
-`meta` (Attribute Set; _optional_)
-: Specifies any [meta-attributes](#chap-meta) for the derivation returned by `fetchurl`.
+- `meta` (Attribute Set; _optional_)
+  : Specifies any [meta-attributes](#chap-meta) for the derivation returned by `fetchurl`.
 
   _Default value:_ `{}`.
 
-`passthru` (Attribute Set; _optional_)
-: Specifies any extra [`passthru`](#chap-passthru) attributes for the derivation returned by `fetchurl`.
+- `passthru` (Attribute Set; _optional_)
+  : Specifies any extra [`passthru`](#chap-passthru) attributes for the derivation returned by `fetchurl`.
   Note that `fetchurl` defines [`passthru` attributes of its own](#ssec-pkgs-fetchers-fetchurl-passthru-outputs).
   Attributes specified in `passthru` can override the default attributes returned by `fetchurl`.
 
   _Default value:_ `{}`.
 
-`preferLocalBuild` (Boolean; _optional_)
-: This is the same attribute as [defined in the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-preferLocalBuild).
+- `preferLocalBuild` (Boolean; _optional_)
+  : This is the same attribute as [defined in the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-preferLocalBuild).
   It is `true` by default because making a remote machine download the content just duplicates network traffic (since the local machine might download the results from the derivation anyway), but this could be useful in cases where network access is restricted on local machines.
 
   _Default value:_ `true`.
 
-`nativeBuildInputs` (List of Attribute Set; _optional_)
-: Additional packages needed to download the content.
+- `nativeBuildInputs` (List of Attribute Set; _optional_)
+  : Additional packages needed to download the content.
   This is useful if you need extra packages for `postFetch` or `netrcPhase`, for example.
   Has the same semantics as in [](#var-stdenv-nativeBuildInputs).
   See [](#ex-fetchers-fetchurl-nixpkgs-version-postfetch) to understand how this can be used with `postFetch`.
@@ -395,9 +395,8 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
 `fetchurl` also defines its own [`passthru`](#chap-passthru) attributes:
 
-`url` (String)
-
-: The same `url` attribute passed in the argument to `fetchurl`.
+- `url` (String)
+  : The same `url` attribute passed in the argument to `fetchurl`.
 
 ### Examples {#ssec-pkgs-fetchers-fetchurl-examples}
 
@@ -540,18 +539,18 @@ This can extended by specifying additional attributes, see [](#ex-fetchers-fetch
 
 The attributes below are treated differently by `fetchzip` when compared to what `fetchurl` expects:
 
-`name` (String; _optional_)
-: Works as defined in `fetchurl`, but has a different default value than `fetchurl`.
+- `name` (String; _optional_)
+  : Works as defined in `fetchurl`, but has a different default value than `fetchurl`.
 
   _Default value:_ `"source"`.
 
-`nativeBuildInputs` (List of Attribute Set; _optional_)
-: Works as defined in `fetchurl`, but it is also augmented by `fetchzip` to include packages to deal with additional archives (such as `.zip`).
+- `nativeBuildInputs` (List of Attribute Set; _optional_)
+  : Works as defined in `fetchurl`, but it is also augmented by `fetchzip` to include packages to deal with additional archives (such as `.zip`).
 
   _Default value:_ `[]`.
 
-`postFetch` (String; _optional_)
-: Works as defined in `fetchurl`, but it is also augmented with the code needed to make `fetchzip` work.
+- `postFetch` (String; _optional_)
+  : Works as defined in `fetchurl`, but it is also augmented with the code needed to make `fetchzip` work.
 
   :::{.caution}
   It is only safe to modify files in `$out` in `postFetch`.
@@ -560,8 +559,8 @@ The attributes below are treated differently by `fetchzip` when compared to what
 
   _Default value:_ `""`.
 
-`stripRoot` (Boolean; _optional_)
-: If `true`, the decompressed contents are moved one level up the directory tree.
+- `stripRoot` (Boolean; _optional_)
+  : If `true`, the decompressed contents are moved one level up the directory tree.
 
   This is useful for archives that decompress into a single directory which commonly includes some values that change with time, such as version numbers.
   When this is the case (and `stripRoot` is `true`), `fetchzip` will remove this directory and make the decompressed contents available in the top-level directory.
@@ -572,8 +571,8 @@ The attributes below are treated differently by `fetchzip` when compared to what
 
   _Default value:_ `true`.
 
-`extension` (String or Null; _optional_)
-: If set, the archive downloaded by `fetchzip` will be renamed to a filename with the extension specified in this attribute.
+- `extension` (String or Null; _optional_)
+  : If set, the archive downloaded by `fetchzip` will be renamed to a filename with the extension specified in this attribute.
 
   This is useful when making `fetchzip` support additional types of archives, because the implementation may use the extension of an archive to determine whether they can decompress it.
   If the URL you're using to download the contents doesn't end with the extension associated with the archive, use this attribute to fix the filename of the archive.
@@ -582,18 +581,18 @@ The attributes below are treated differently by `fetchzip` when compared to what
 
   _Default value:_ `null`.
 
-`recursiveHash` (Boolean; _optional_)
-: Works [as defined in `fetchurl`](#sec-pkgs-fetchers-fetchurl-inputs-recursiveHash), but its default value is different than for `fetchurl`.
+- `recursiveHash` (Boolean; _optional_)
+  : Works [as defined in `fetchurl`](#sec-pkgs-fetchers-fetchurl-inputs-recursiveHash), but its default value is different than for `fetchurl`.
 
   _Default value:_ `true`.
 
-`downloadToTemp` (Boolean; _optional_)
-: Works [as defined in `fetchurl`](#sec-pkgs-fetchers-fetchurl-inputs-downloadToTemp), but its default value is different than for `fetchurl`.
+- `downloadToTemp` (Boolean; _optional_)
+  : Works [as defined in `fetchurl`](#sec-pkgs-fetchers-fetchurl-inputs-downloadToTemp), but its default value is different than for `fetchurl`.
 
   _Default value:_ `true`.
 
-`extraPostFetch` **DEPRECATED**
-: This attribute is deprecated.
+- `extraPostFetch` **DEPRECATED**
+  : This attribute is deprecated.
   Please use `postFetch` instead.
 
   This attribute is **not** passed through to `fetchurl`.
@@ -783,21 +782,18 @@ Additionally, the following optional arguments can be given:
 : Shell code executed after the repository has been fetched successfully.
   This can do things like check or transform the file.
 
-*`leaveDotGit`* (Boolean)
-
-: Whether the `.git` directory of the clone should *not* be removed after checkout.
+- *`leaveDotGit`* (Boolean)
+  : Whether the `.git` directory of the clone should *not* be removed after checkout.
 
   Be warned though that the git repository format is not stable and this flag is therefore not suitable for actual use by itself.
   Only use this for testing purposes or in conjunction with removing the `.git` directory in `postFetch`.
 
-*`deepClone`* (Boolean)
-
-: Clone the entire repository as opposing to just creating a shallow clone.
+- *`deepClone`* (Boolean)
+  : Clone the entire repository as opposing to just creating a shallow clone.
   This implies `leaveDotGit`.
 
-*`sparseCheckout`* (List of String)
-
-: Prevent git from fetching unnecessary blobs from server.
+- *`sparseCheckout`* (List of String)
+  : Prevent git from fetching unnecessary blobs from server.
   This is useful if only parts of the repository are needed.
 
   ::: {.example #ex-fetchgit-sparseCheckout}
diff --git a/doc/build-helpers/images/binarycache.section.md b/doc/build-helpers/images/binarycache.section.md
index 46b43bd4f65a..f75c38ada819 100644
--- a/doc/build-helpers/images/binarycache.section.md
+++ b/doc/build-helpers/images/binarycache.section.md
@@ -13,9 +13,8 @@ The transitive closure of these derivations' outputs will be copied into the cac
 
 ## Optional arguments {#sec-pkgs-binary-cache-arguments}
 
-`compression` (`"none"` or `"xz"` or `"zstd"`; _optional_)
-
-: The compression algorithm to use.
+- `compression` (`"none"` or `"xz"` or `"zstd"`; _optional_)
+  : The compression algorithm to use.
 
   _Default value:_ `zstd`.
 
diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
index fbb0df85d647..96103618dc7f 100644
--- a/doc/build-helpers/images/dockertools.section.md
+++ b/doc/build-helpers/images/dockertools.section.md
@@ -29,20 +29,17 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
 
 `buildImage` expects an argument with the following attributes:
 
-`name` (String)
+- `name` (String)
+  : The name of the generated image.
 
-: The name of the generated image.
-
-`tag` (String or Null; _optional_)
-
-: Tag of the generated image.
+- `tag` (String or Null; _optional_)
+  : Tag of the generated image.
   If `null`, the hash of the nix derivation will be used as the tag.
 
   _Default value:_ `null`.
 
-`fromImage` (Path or Null; _optional_)
-
-: The repository tarball of an image to be used as the base for the generated image.
+- `fromImage` (Path or Null; _optional_)
+  : The repository tarball of an image to be used as the base for the generated image.
   It must be a valid Docker image, such as one exported by `docker image save`, or another image built with the `dockerTools` utility functions.
   This can be seen as an equivalent of `FROM fromImage` in a `Dockerfile`.
   A value of `null` can be seen as an equivalent of `FROM scratch`.
@@ -56,9 +53,8 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
 
   _Default value:_ `null`.
 
-`fromImageName` (String or Null; _optional_)
-
-: Used to specify the image within the repository tarball in case it contains multiple images.
+- `fromImageName` (String or Null; _optional_)
+  : Used to specify the image within the repository tarball in case it contains multiple images.
   A value of `null` means that `buildImage` will use the first image available in the repository.
 
   :::{.note}
@@ -67,9 +63,8 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
 
   _Default value:_ `null`.
 
-`fromImageTag` (String or Null; _optional_)
-
-: Used to specify the image within the repository tarball in case it contains multiple images.
+- `fromImageTag` (String or Null; _optional_)
+  : Used to specify the image within the repository tarball in case it contains multiple images.
   A value of `null` means that `buildImage` will use the first image available in the repository.
 
   :::{.note}
@@ -78,25 +73,22 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
 
   _Default value:_ `null`.
 
-`copyToRoot` (Path, List of Paths, or Null; _optional_)
-
-: Files to add to the generated image.
+- `copyToRoot` (Path, List of Paths, or Null; _optional_)
+  : Files to add to the generated image.
   Anything that coerces to a path (e.g. a derivation) can also be used.
   This can be seen as an equivalent of `ADD contents/ /` in a `Dockerfile`.
 
   _Default value:_ `null`.
 
-`keepContentsDirlinks` (Boolean; _optional_)
-
-: When adding files to the generated image (as specified by `copyToRoot`), this attribute controls whether to preserve symlinks to directories.
+- `keepContentsDirlinks` (Boolean; _optional_)
+  : When adding files to the generated image (as specified by `copyToRoot`), this attribute controls whether to preserve symlinks to directories.
   If `false`, the symlinks will be transformed into directories.
   This behaves the same as `rsync -k` when `keepContentsDirlinks` is `false`, and the same as `rsync -K` when `keepContentsDirlinks` is `true`.
 
   _Default value:_ `false`.
 
-`runAsRoot` (String or Null; _optional_)
-
-: A bash script that will run as root inside a VM that contains the existing layers of the base image and the new generated layer (including the files from `copyToRoot`).
+- `runAsRoot` (String or Null; _optional_)
+  : A bash script that will run as root inside a VM that contains the existing layers of the base image and the new generated layer (including the files from `copyToRoot`).
   The script will be run with a working directory of `/`.
   This can be seen as an equivalent of `RUN ...` in a `Dockerfile`.
   A value of `null` means that this step in the image generation process will be skipped.
@@ -116,9 +108,8 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
 
   _Default value:_ `null`.
 
-`extraCommands` (String; _optional_)
-
-: A bash script that will run before the layer created by `buildImage` is finalised.
+- `extraCommands` (String; _optional_)
+  : A bash script that will run before the layer created by `buildImage` is finalised.
   The script will be run on some (opaque) working directory which will become `/` once the layer is created.
   This is similar to `runAsRoot`, but the script specified in `extraCommands` is **not** run as root, and does not involve creating a VM.
   It is simply run as part of building the derivation that outputs the layer created by `buildImage`.
@@ -127,39 +118,34 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
 
   _Default value:_ `""`.
 
-`config` (Attribute Set or Null; _optional_)
-
-: Used to specify the configuration of the containers that will be started off the generated image.
+- `config` (Attribute Set or Null; _optional_)
+  : Used to specify the configuration of the containers that will be started off the generated image.
   Must be an attribute set, with each attribute as listed in the [Docker Image Specification v1.3.0](https://github.com/moby/moby/blob/46f7ab808b9504d735d600e259ca0723f76fb164/image/spec/spec.md#image-json-field-descriptions).
 
   _Default value:_ `null`.
 
-`architecture` (String; _optional_)
-
-: Used to specify the image architecture.
+- `architecture` (String; _optional_)
+  : Used to specify the image architecture.
   This is useful for multi-architecture builds that don't need cross compiling.
   If specified, its value should follow the [OCI Image Configuration Specification](https://github.com/opencontainers/image-spec/blob/main/config.md#properties), which should still be compatible with Docker.
   According to the linked specification, all possible values for `$GOARCH` in [the Go docs](https://go.dev/doc/install/source#environment) should be valid, but will commonly be one of `386`, `amd64`, `arm`, or `arm64`.
 
   _Default value:_ the same value from `pkgs.go.GOARCH`.
 
-`diskSize` (Number; _optional_)
-
-: Controls the disk size (in megabytes) of the VM used to run the script specified in `runAsRoot`.
+- `diskSize` (Number; _optional_)
+  : Controls the disk size (in megabytes) of the VM used to run the script specified in `runAsRoot`.
   This attribute is ignored if `runAsRoot` is `null`.
 
   _Default value:_ 1024.
 
-`buildVMMemorySize` (Number; _optional_)
-
-: Controls the amount of memory (in megabytes) provisioned for the VM used to run the script specified in `runAsRoot`.
+- `buildVMMemorySize` (Number; _optional_)
+  : Controls the amount of memory (in megabytes) provisioned for the VM used to run the script specified in `runAsRoot`.
   This attribute is ignored if `runAsRoot` is `null`.
 
   _Default value:_ 512.
 
-`created` (String; _optional_)
-
-: Specifies the time of creation of the generated image.
+- `created` (String; _optional_)
+  : Specifies the time of creation of the generated image.
   This should be either a date and time formatted according to [ISO-8601](https://en.wikipedia.org/wiki/ISO_8601) or `"now"`, in which case `buildImage` will use the current date.
 
   See [](#ex-dockerTools-buildImage-creatednow) for how to use `"now"`.
@@ -170,28 +156,24 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
 
   _Default value:_ `"1970-01-01T00:00:01Z"`.
 
-`uid` (Number; _optional_)
-
-: The uid of the user that will own the files packed in the new layer built by `buildImage`.
+- `uid` (Number; _optional_)
+  : The uid of the user that will own the files packed in the new layer built by `buildImage`.
 
   _Default value:_ 0.
 
-`gid` (Number; _optional_)
-
-: The gid of the group that will own the files packed in the new layer built by `buildImage`.
+- `gid` (Number; _optional_)
+  : The gid of the group that will own the files packed in the new layer built by `buildImage`.
 
   _Default value:_ 0.
 
-`compressor` (String; _optional_)
-
-: Selects the algorithm used to compress the image.
+- `compressor` (String; _optional_)
+  : Selects the algorithm used to compress the image.
 
   _Default value:_ `"gz"`.\
   _Possible values:_ `"none"`, `"gz"`, `"zstd"`.
 
-`includeNixDB` (Boolean; _optional_)
-
-: Populate the nix database in the image with the dependencies of `copyToRoot`.
+- `includeNixDB` (Boolean; _optional_)
+  : Populate the nix database in the image with the dependencies of `copyToRoot`.
   The main purpose is to be able to use nix commands in the container.
 
   :::{.caution}
@@ -202,27 +184,23 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
 
   _Default value:_ `false`.
 
-`contents` **DEPRECATED**
-
-: This attribute is deprecated, and users are encouraged to use `copyToRoot` instead.
+- `contents` **DEPRECATED**
+  : This attribute is deprecated, and users are encouraged to use `copyToRoot` instead.
 
 ### Passthru outputs {#ssec-pkgs-dockerTools-buildImage-passthru-outputs}
 
 `buildImage` defines a few [`passthru`](#chap-passthru) attributes:
 
-`buildArgs` (Attribute Set)
-
-: The argument passed to `buildImage` itself.
+- `buildArgs` (Attribute Set)
+  : The argument passed to `buildImage` itself.
   This allows you to inspect all attributes specified in the argument, as described above.
 
-`layer` (Attribute Set)
-
-: The derivation with the layer created by `buildImage`.
+- `layer` (Attribute Set)
+  : The derivation with the layer created by `buildImage`.
   This allows easier inspection of the contents added by `buildImage` in the generated image.
 
-`imageTag` (String)
-
-: The tag of the generated image.
+- `imageTag` (String)
+  : The tag of the generated image.
   This is useful if no tag was specified in the attributes of the argument to `buildImage`, because an automatic tag will be used instead.
   `imageTag` allows you to retrieve the value of the tag used in this case.
 
@@ -478,20 +456,17 @@ This allows the function to produce reproducible images.
 
 `streamLayeredImage` expects one argument with the following attributes:
 
-`name` (String)
-
-: The name of the generated image.
-
-`tag` (String or Null; _optional_)
+- `name` (String)
+  : The name of the generated image.
 
-: Tag of the generated image.
+- `tag` (String or Null; _optional_)
+  : Tag of the generated image.
   If `null`, the hash of the nix derivation will be used as the tag.
 
   _Default value:_ `null`.
 
-`fromImage`(Path or Null; _optional_)
-
-: The repository tarball of an image to be used as the base for the generated image.
+- `fromImage`(Path or Null; _optional_)
+  : The repository tarball of an image to be used as the base for the generated image.
   It must be a valid Docker image, such as one exported by `docker image save`, or another image built with the `dockerTools` utility functions.
   This can be seen as an equivalent of `FROM fromImage` in a `Dockerfile`.
   A value of `null` can be seen as an equivalent of `FROM scratch`.
@@ -500,9 +475,8 @@ This allows the function to produce reproducible images.
 
   _Default value:_ `null`.
 
-`contents` (Path or List of Paths; _optional_) []{#dockerTools-buildLayeredImage-arg-contents}
-
-: Directories whose contents will be added to the generated image.
+- `contents` (Path or List of Paths; _optional_) []{#dockerTools-buildLayeredImage-arg-contents}
+  : Directories whose contents will be added to the generated image.
   Things that coerce to paths (e.g. a derivation) can also be used.
   This can be seen as an equivalent of `ADD contents/ /` in a `Dockerfile`.
 
@@ -512,9 +486,8 @@ This allows the function to produce reproducible images.
 
   _Default value:_ `[]`
 
-`config` (Attribute Set or Null; _optional_) []{#dockerTools-buildLayeredImage-arg-config}
-
-: Used to specify the configuration of the containers that will be started off the generated image.
+- `config` (Attribute Set or Null; _optional_) []{#dockerTools-buildLayeredImage-arg-config}
+  : Used to specify the configuration of the containers that will be started off the generated image.
   Must be an attribute set, with each attribute as listed in the [Docker Image Specification v1.3.0](https://github.com/moby/moby/blob/46f7ab808b9504d735d600e259ca0723f76fb164/image/spec/spec.md#image-json-field-descriptions).
 
   If any packages are used directly in `config`, they will be automatically included in the generated image.
@@ -522,18 +495,16 @@ This allows the function to produce reproducible images.
 
   _Default value:_ `null`.
 
-`architecture` (String; _optional_)
-
-: Used to specify the image architecture.
+- `architecture` (String; _optional_)
+  : Used to specify the image architecture.
   This is useful for multi-architecture builds that don't need cross compiling.
   If specified, its value should follow the [OCI Image Configuration Specification](https://github.com/opencontainers/image-spec/blob/main/config.md#properties), which should still be compatible with Docker.
   According to the linked specification, all possible values for `$GOARCH` in [the Go docs](https://go.dev/doc/install/source#environment) should be valid, but will commonly be one of `386`, `amd64`, `arm`, or `arm64`.
 
   _Default value:_ the same value from `pkgs.go.GOARCH`.
 
-`created` (String; _optional_)
-
-: Specifies the time of creation of the generated image.
+- `created` (String; _optional_)
+  : Specifies the time of creation of the generated image.
   This date will be used for the image metadata.
   This should be either a date and time formatted according to [ISO-8601](https://en.wikipedia.org/wiki/ISO_8601) or `"now"`, in which case the current date will be used.
 
@@ -543,9 +514,8 @@ This allows the function to produce reproducible images.
 
   _Default value:_ `"1970-01-01T00:00:01Z"`.
 
-`mtime` (String; _optional_)
-
-: Specifies the time used for the modification timestamp of files within the layers of the generated image.
+- `mtime` (String; _optional_)
+  : Specifies the time used for the modification timestamp of files within the layers of the generated image.
   This should be either a date and time formatted according to [ISO-8601](https://en.wikipedia.org/wiki/ISO_8601) or `"now"`, in which case the current date will be used.
 
   :::{.caution}
@@ -555,19 +525,17 @@ This allows the function to produce reproducible images.
 
   _Default value:_ `"1970-01-01T00:00:01Z"`.
 
-`uid` (Number; _optional_) []{#dockerTools-buildLayeredImage-arg-uid}
-`gid` (Number; _optional_) []{#dockerTools-buildLayeredImage-arg-gid}
-`uname` (String; _optional_) []{#dockerTools-buildLayeredImage-arg-uname}
-`gname` (String; _optional_) []{#dockerTools-buildLayeredImage-arg-gname}
-
-: Credentials for Nix store ownership.
+- `uid` (Number; _optional_) []{#dockerTools-buildLayeredImage-arg-uid}
+- `gid` (Number; _optional_) []{#dockerTools-buildLayeredImage-arg-gid}
+- `uname` (String; _optional_) []{#dockerTools-buildLayeredImage-arg-uname}
+- `gname` (String; _optional_) []{#dockerTools-buildLayeredImage-arg-gname}
+  : Credentials for Nix store ownership.
   Can be overridden to e.g. `1000` / `1000` / `"user"` / `"user"` to enable building a container where Nix can be used as an unprivileged user in single-user mode.
 
   _Default value:_ `0` / `0` / `"root"` / `"root"`
 
-`maxLayers` (Number; _optional_) []{#dockerTools-buildLayeredImage-arg-maxLayers}
-
-: The maximum number of layers that will be used by the generated image.
+- `maxLayers` (Number; _optional_) []{#dockerTools-buildLayeredImage-arg-maxLayers}
+  : The maximum number of layers that will be used by the generated image.
   If a `fromImage` was specified, the number of layers used by `fromImage` will be subtracted from `maxLayers` to ensure that the image generated will have at most `maxLayers`.
 
   :::{.caution}
@@ -577,16 +545,14 @@ This allows the function to produce reproducible images.
 
   _Default value:_ 100.
 
-`extraCommands` (String; _optional_)
-
-: A bash script that will run in the context of the layer created with the contents specified by `contents`.
+- `extraCommands` (String; _optional_)
+  : A bash script that will run in the context of the layer created with the contents specified by `contents`.
   At the moment this script runs, only the contents directly specified by `contents` will be available as links.
 
   _Default value:_ `""`.
 
-`fakeRootCommands` (String; _optional_)
-
-: A bash script that will run in the context of the layer created with the contents specified by `contents`.
+- `fakeRootCommands` (String; _optional_)
+  : A bash script that will run in the context of the layer created with the contents specified by `contents`.
   During the process to generate that layer, the script in `extraCommands` will be run first, if specified.
   After that, a {manpage}`fakeroot(1)` environment will be entered.
   The script specified in `fakeRootCommands` runs inside the fakeroot environment, and the layer is then generated from the view of the files inside the fakeroot environment.
@@ -601,9 +567,8 @@ This allows the function to produce reproducible images.
 
   _Default value:_ `""`.
 
-`enableFakechroot` (Boolean; _optional_)
-
-: By default, the script specified in `fakeRootCommands` only runs inside a fakeroot environment.
+- `enableFakechroot` (Boolean; _optional_)
+  : By default, the script specified in `fakeRootCommands` only runs inside a fakeroot environment.
   If `enableFakechroot` is `true`, a more complete chroot environment will be created using [`proot`](https://proot-me.github.io/) before running the script in `fakeRootCommands`.
   Files in the Nix store will be available.
   This allows scripts that perform installation in `/` to work as expected.
@@ -611,9 +576,8 @@ This allows the function to produce reproducible images.
 
   _Default value:_ `false`
 
-`includeStorePaths` (Boolean; _optional_)
-
-: The files specified in `contents` are put into layers in the generated image.
+- `includeStorePaths` (Boolean; _optional_)
+  : The files specified in `contents` are put into layers in the generated image.
   If `includeStorePaths` is `false`, the actual files will not be included in the generated image, and only links to them will be added instead.
   It is **not recommended** to set this to `false` unless you have other tooling to insert the store paths via other means (such as bind mounting the host store) when running containers with the generated image.
   If you don't provide any extra tooling, the generated image won't run properly.
@@ -622,9 +586,8 @@ This allows the function to produce reproducible images.
 
   _Default value:_ `true`
 
-`includeNixDB` (Boolean; _optional_)
-
-: Populate the nix database in the image with the dependencies of `copyToRoot`.
+- `includeNixDB` (Boolean; _optional_)
+  : Populate the nix database in the image with the dependencies of `copyToRoot`.
   The main purpose is to be able to use nix commands in the container.
 
   :::{.caution}
@@ -635,9 +598,8 @@ This allows the function to produce reproducible images.
 
   _Default value:_ `false`.
 
-`passthru` (Attribute Set; _optional_)
-
-: Use this to pass any attributes as [`passthru`](#chap-passthru) for the resulting derivation.
+- `passthru` (Attribute Set; _optional_)
+  : Use this to pass any attributes as [`passthru`](#chap-passthru) for the resulting derivation.
 
   _Default value:_ `{}`
 
@@ -645,9 +607,8 @@ This allows the function to produce reproducible images.
 
 `streamLayeredImage` also defines its own [`passthru`](#chap-passthru) attributes:
 
-`imageTag` (String)
-
-: The tag of the generated image.
+- `imageTag` (String)
+  : The tag of the generated image.
   This is useful if no tag was specified in the attributes of the argument to the function, because an automatic tag will be used instead.
   `imageTag` allows you to retrieve the value of the tag used in this case.
 
@@ -817,16 +778,14 @@ See [](#ex-dockerTools-pullImage-nixprefetchdocker) for a tool that can help gat
 
 `pullImage` expects a single argument with the following attributes:
 
-`imageName` (String)
-
-: Specifies the name of the image to be downloaded, as well as the registry endpoint.
+- `imageName` (String)
+  : Specifies the name of the image to be downloaded, as well as the registry endpoint.
   By default, the `docker.io` registry is used.
   To specify a different registry, prepend the endpoint to `imageName`, separated by a slash (`/`).
   See [](#ex-dockerTools-pullImage-differentregistry) for how to do that.
 
-`imageDigest` (String)
-
-: Specifies the digest of the image to be downloaded.
+- `imageDigest` (String)
+  : Specifies the digest of the image to be downloaded.
 
   :::{.tip}
   **Why can't I specify a tag to pull from, and have to use a digest instead?**
@@ -838,53 +797,46 @@ See [](#ex-dockerTools-pullImage-nixprefetchdocker) for a tool that can help gat
   Providing a digest helps ensure that you will still be able to build the same Nix code and get the same output even if newer versions of an image are released.
   :::
 
-`sha256` (String)
-
-: The hash of the image after it is downloaded.
+- `sha256` (String)
+  : The hash of the image after it is downloaded.
   Internally, this is passed to the [`outputHash`](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-outputHash) attribute of the resulting derivation.
   This is needed to provide a guarantee to Nix that the contents of the image haven't changed, because Nix doesn't support the value in `imageDigest`.
 
-`finalImageName` (String; _optional_)
-
-: Specifies the name that will be used for the image after it has been downloaded.
+- `finalImageName` (String; _optional_)
+  : Specifies the name that will be used for the image after it has been downloaded.
   This only applies after the image is downloaded, and is not used to identify the image to be downloaded in the registry.
   Use `imageName` for that instead.
 
   _Default value:_ the same value specified in `imageName`.
 
-`finalImageTag` (String; _optional_)
-
-: Specifies the tag that will be used for the image after it has been downloaded.
+- `finalImageTag` (String; _optional_)
+  : Specifies the tag that will be used for the image after it has been downloaded.
   This only applies after the image is downloaded, and is not used to identify the image to be downloaded in the registry.
 
   _Default value:_ `"latest"`.
 
-`os` (String; _optional_)
-
-: Specifies the operating system of the image to pull.
+- `os` (String; _optional_)
+  : Specifies the operating system of the image to pull.
   If specified, its value should follow the [OCI Image Configuration Specification](https://github.com/opencontainers/image-spec/blob/main/config.md#properties), which should still be compatible with Docker.
   According to the linked specification, all possible values for `$GOOS` in [the Go docs](https://go.dev/doc/install/source#environment) should be valid, but will commonly be one of `darwin` or `linux`.
 
   _Default value:_ `"linux"`.
 
-`arch` (String; _optional_)
-
-: Specifies the architecture of the image to pull.
+- `arch` (String; _optional_)
+  : Specifies the architecture of the image to pull.
   If specified, its value should follow the [OCI Image Configuration Specification](https://github.com/opencontainers/image-spec/blob/main/config.md#properties), which should still be compatible with Docker.
   According to the linked specification, all possible values for `$GOARCH` in [the Go docs](https://go.dev/doc/install/source#environment) should be valid, but will commonly be one of `386`, `amd64`, `arm`, or `arm64`.
 
   _Default value:_ the same value from `pkgs.go.GOARCH`.
 
-`tlsVerify` (Boolean; _optional_)
-
-: Used to enable or disable HTTPS and TLS certificate verification when communicating with the chosen Docker registry.
+- `tlsVerify` (Boolean; _optional_)
+  : Used to enable or disable HTTPS and TLS certificate verification when communicating with the chosen Docker registry.
   Setting this to `false` will make `pullImage` connect to the registry through HTTP.
 
   _Default value:_ `true`.
 
-`name` (String; _optional_)
-
-: The name used for the output in the Nix store path.
+- `name` (String; _optional_)
+  : The name used for the output in the Nix store path.
 
   _Default value:_ a value derived from `finalImageName` and `finalImageTag`, with some symbols replaced.
   It is recommended to treat the default as an opaque value.
@@ -978,9 +930,8 @@ Because of this, using this function requires the `kvm` device to be available,
 
 `exportImage` expects an argument with the following attributes:
 
-`fromImage` (Attribute Set or String)
-
-: The repository tarball of the image whose filesystem will be exported.
+- `fromImage` (Attribute Set or String)
+  : The repository tarball of the image whose filesystem will be exported.
   It must be a valid Docker image, such as one exported by `docker image save`, or another image built with the `dockerTools` utility functions.
 
   If `name` is not specified, `fromImage` must be an Attribute Set corresponding to a derivation, i.e. it can't be a path to a tarball.
@@ -988,9 +939,8 @@ Because of this, using this function requires the `kvm` device to be available,
 
   See [](#ex-dockerTools-exportImage-naming) and [](#ex-dockerTools-exportImage-fromImagePath) to understand the connection between `fromImage`, `name`, and the name used for the output of `exportImage`.
 
-`fromImageName` (String or Null; _optional_)
-
-: Used to specify the image within the repository tarball in case it contains multiple images.
+- `fromImageName` (String or Null; _optional_)
+  : Used to specify the image within the repository tarball in case it contains multiple images.
   A value of `null` means that `exportImage` will use the first image available in the repository.
 
   :::{.note}
@@ -999,9 +949,8 @@ Because of this, using this function requires the `kvm` device to be available,
 
   _Default value:_ `null`.
 
-`fromImageTag` (String or Null; _optional_)
-
-: Used to specify the image within the repository tarball in case it contains multiple images.
+- `fromImageTag` (String or Null; _optional_)
+  : Used to specify the image within the repository tarball in case it contains multiple images.
   A value of `null` means that `exportImage` will use the first image available in the repository.
 
   :::{.note}
@@ -1010,15 +959,13 @@ Because of this, using this function requires the `kvm` device to be available,
 
   _Default value:_ `null`.
 
-`diskSize` (Number; _optional_)
-
-: Controls the disk size (in megabytes) of the VM used to unpack the image.
+- `diskSize` (Number; _optional_)
+  : Controls the disk size (in megabytes) of the VM used to unpack the image.
 
   _Default value:_ 1024.
 
-`name` (String; _optional_)
-
-: The name used for the output in the Nix store path.
+- `name` (String; _optional_)
+  : The name used for the output in the Nix store path.
 
   _Default value:_ the value of `fromImage.name`.
 
@@ -1443,66 +1390,57 @@ The environment in the image doesn't match `nix-shell` or `nix-build` exactly, a
 
 `streamNixShellImage` expects one argument with the following attributes:
 
-`drv` (Attribute Set)
-
-: The derivation for which the environment in the image will be set up.
+- `drv` (Attribute Set)
+  : The derivation for which the environment in the image will be set up.
   Adding packages to the Docker image is possible by extending the list of `nativeBuildInputs` of this derivation.
   See [](#ex-dockerTools-streamNixShellImage-extendingBuildInputs) for how to do that.
   Similarly, you can extend the image initialization script by extending `shellHook`.
   [](#ex-dockerTools-streamNixShellImage-addingShellHook) shows how to do that.
 
-`name` (String; _optional_)
-
-: The name of the generated image.
+- `name` (String; _optional_)
+  : The name of the generated image.
 
   _Default value:_ the value of `drv.name + "-env"`.
 
-`tag` (String or Null; _optional_)
-
-: Tag of the generated image.
+- `tag` (String or Null; _optional_)
+  : Tag of the generated image.
   If `null`, the hash of the nix derivation that builds the Docker image will be used as the tag.
 
   _Default value:_ `null`.
 
-`uid` (Number; _optional_)
-
-: The user ID to run the container as.
+- `uid` (Number; _optional_)
+  : The user ID to run the container as.
   This can be seen as a `nixbld` build user.
 
   _Default value:_ 1000.
 
-`gid` (Number; _optional_)
-
-: The group ID to run the container as.
+- `gid` (Number; _optional_)
+  : The group ID to run the container as.
   This can be seen as a `nixbld` build group.
 
   _Default value:_ 1000.
 
-`homeDirectory` (String; _optional_)
-
-: The home directory of the user the container is running as.
+- `homeDirectory` (String; _optional_)
+  : The home directory of the user the container is running as.
 
   _Default value:_ `/build`.
 
-`shell` (String; _optional_)
-
-: The path to the `bash` binary to use as the shell.
+- `shell` (String; _optional_)
+  : The path to the `bash` binary to use as the shell.
   This shell is started when running the image.
   This can be seen as an equivalent of the `NIX_BUILD_SHELL` [environment variable](https://nixos.org/manual/nix/stable/command-ref/nix-shell.html#environment-variables) for {manpage}`nix-shell(1)`.
 
   _Default value:_ the `bash` binary from the `bashInteractive` package.
 
-`command` (String or Null; _optional_)
-
-: If specified, this command will be run in the environment of the derivation in an interactive shell.
+- `command` (String or Null; _optional_)
+  : If specified, this command will be run in the environment of the derivation in an interactive shell.
   A call to `exit` will be added after the command if it is specified, so the shell will exit after it's finished running.
   This can be seen as an equivalent of the `--command` option in {manpage}`nix-shell(1)`.
 
   _Default value:_ `null`.
 
-`run` (String or Null; _optional_)
-
-: Similar to the `command` attribute, but runs the command in a non-interactive shell instead.
+- `run` (String or Null; _optional_)
+  : Similar to the `command` attribute, but runs the command in a non-interactive shell instead.
   A call to `exit` will be added after the command if it is specified, so the shell will exit after it's finished running.
   This can be seen as an equivalent of the `--run` option in {manpage}`nix-shell(1)`.
 
diff --git a/doc/build-helpers/images/ocitools.section.md b/doc/build-helpers/images/ocitools.section.md
index 5101dd81715b..9975aee6a784 100644
--- a/doc/build-helpers/images/ocitools.section.md
+++ b/doc/build-helpers/images/ocitools.section.md
@@ -27,14 +27,12 @@ Note that no user namespace is created, which means that you won't be able to ru
 
 `buildContainer` expects an argument with the following attributes:
 
-`args` (List of String)
-
-: Specifies a set of arguments to run inside the container.
+- `args` (List of String)
+  : Specifies a set of arguments to run inside the container.
   Any packages referenced by `args` will be made available inside the container.
 
-`mounts` (Attribute Set; _optional_)
-
-: Would specify additional mounts that the runtime must make available to the container.
+- `mounts` (Attribute Set; _optional_)
+  : Would specify additional mounts that the runtime must make available to the container.
 
   :::{.warning}
   As explained in [issue #290879](https://github.com/NixOS/nixpkgs/issues/290879), this attribute is currently ignored.
@@ -46,23 +44,20 @@ Note that no user namespace is created, which means that you won't be able to ru
 
   _Default value:_ `{}`.
 
-`readonly` (Boolean; _optional_)
-
-: If `true`, sets the container's root filesystem as read-only.
+- `readonly` (Boolean; _optional_)
+  : If `true`, sets the container's root filesystem as read-only.
 
   _Default value:_ `false`.
 
-`os` **DEPRECATED**
-
-: Specifies the operating system on which the container filesystem is based on.
+- `os` **DEPRECATED**
+  : Specifies the operating system on which the container filesystem is based on.
   If specified, its value should follow the [OCI Image Configuration Specification](https://github.com/opencontainers/image-spec/blob/main/config.md#properties).
   According to the linked specification, all possible values for `$GOOS` in [the Go docs](https://go.dev/doc/install/source#environment) should be valid, but will commonly be one of `darwin` or `linux`.
 
   _Default value:_ `"linux"`.
 
-`arch` **DEPRECATED**
-
-: Used to specify the architecture for which the binaries in the container filesystem have been compiled.
+- `arch` **DEPRECATED**
+  : Used to specify the architecture for which the binaries in the container filesystem have been compiled.
   If specified, its value should follow the [OCI Image Configuration Specification](https://github.com/opencontainers/image-spec/blob/main/config.md#properties).
   According to the linked specification, all possible values for `$GOARCH` in [the Go docs](https://go.dev/doc/install/source#environment) should be valid, but will commonly be one of `386`, `amd64`, `arm`, or `arm64`.
 
diff --git a/doc/build-helpers/images/portableservice.section.md b/doc/build-helpers/images/portableservice.section.md
index 43e44fe33aec..6baab433be91 100644
--- a/doc/build-helpers/images/portableservice.section.md
+++ b/doc/build-helpers/images/portableservice.section.md
@@ -15,39 +15,33 @@ See [](#ex-portableService-hello) to understand how to use the output of `portab
 
 `portableService` expects one argument with the following attributes:
 
-`pname` (String)
-
-: The name of the portable service.
+- `pname` (String)
+  : The name of the portable service.
   The generated image will be named according to the template `$pname_$version.raw`, which is supported by the Portable Services specification.
 
-`version` (String)
-
-: The version of the portable service.
+- `version` (String)
+  : The version of the portable service.
   The generated image will be named according to the template `$pname_$version.raw`, which is supported by the Portable Services specification.
 
-`units` (List of Attribute Set)
-
-: A list of derivations for systemd unit files.
+- `units` (List of Attribute Set)
+  : A list of derivations for systemd unit files.
   Each derivation must produce a single file, and must have a name that starts with the value of `pname` and ends with the suffix of the unit type (e.g. ".service", ".socket", ".timer", and so on).
   See [](#ex-portableService-hello) to better understand this naming constraint.
 
-`description` (String or Null; _optional_)
-
-: If specified, the value is added as `PORTABLE_PRETTY_NAME` to the `/etc/os-release` file in the generated image.
+- `description` (String or Null; _optional_)
+  : If specified, the value is added as `PORTABLE_PRETTY_NAME` to the `/etc/os-release` file in the generated image.
   This could be used to provide more information to anyone inspecting the image.
 
   _Default value:_ `null`.
 
-`homepage` (String or Null; _optional_)
-
-: If specified, the value is added as `HOME_URL` to the `/etc/os-release` file in the generated image.
+- `homepage` (String or Null; _optional_)
+  : If specified, the value is added as `HOME_URL` to the `/etc/os-release` file in the generated image.
   This could be used to provide more information to anyone inspecting the image.
 
   _Default value:_ `null`.
 
-`symlinks` (List of Attribute Set; _optional_)
-
-: A list of attribute sets in the format `{object, symlink}`.
+- `symlinks` (List of Attribute Set; _optional_)
+  : A list of attribute sets in the format `{object, symlink}`.
   For each item in the list, `portableService` will create a symlink in the path specified by `symlink` (relative to the root of the image) that points to `object`.
 
   All packages that `object` depends on and their dependencies are automatically copied into the image.
@@ -57,28 +51,24 @@ See [](#ex-portableService-hello) to understand how to use the output of `portab
 
   _Default value:_ `[]`.
 
-`contents` (List of Attribute Set; _optional_)
-
-: A list of additional derivations to be included as-is in the image.
+- `contents` (List of Attribute Set; _optional_)
+  : A list of additional derivations to be included as-is in the image.
   These derivations will be included directly in a `/nix/store` directory inside the image.
 
   _Default value:_ `[]`.
 
-`squashfsTools` (Attribute Set; _optional_)
-
-: Allows you to override the package that provides {manpage}`mksquashfs(1)`, which is used internally by `portableService`.
+- `squashfsTools` (Attribute Set; _optional_)
+  : Allows you to override the package that provides {manpage}`mksquashfs(1)`, which is used internally by `portableService`.
 
   _Default value:_ `pkgs.squashfsTools`.
 
-`squash-compression` (String; _optional_)
-
-: Passed as the compression option to {manpage}`mksquashfs(1)`, which is used internally by `portableService`.
+- `squash-compression` (String; _optional_)
+  : Passed as the compression option to {manpage}`mksquashfs(1)`, which is used internally by `portableService`.
 
   _Default value:_ `"xz -Xdict-size 100%"`.
 
-`squash-block-size` (String; _optional_)
-
-: Passed as the block size option to {manpage}`mksquashfs(1)`, which is used internally by `portableService`.
+- `squash-block-size` (String; _optional_)
+  : Passed as the block size option to {manpage}`mksquashfs(1)`, which is used internally by `portableService`.
 
   _Default value:_ `"1M"`.
 
diff --git a/doc/build-helpers/special/fakenss.section.md b/doc/build-helpers/special/fakenss.section.md
index 7b1b6f2576f2..39d063f2b81c 100644
--- a/doc/build-helpers/special/fakenss.section.md
+++ b/doc/build-helpers/special/fakenss.section.md
@@ -16,9 +16,8 @@ If you need that to be available, see [`dockerTools.binSh`](#sssec-pkgs-dockerTo
 `fakeNss` is made available in Nixpkgs as a package rather than a function, but it has two attributes that can be overridden and might be useful in particular cases.
 For more details on how overriding works, see [](#ex-fakeNss-overriding) and [](#sec-pkg-override).
 
-`extraPasswdLines` (List of Strings; _optional_)
-
-: A list of lines that will be added to `/etc/passwd`.
+- `extraPasswdLines` (List of Strings; _optional_)
+  : A list of lines that will be added to `/etc/passwd`.
   Useful if extra users need to exist in the output of `fakeNss`.
   If `extraPasswdLines` is specified, it will **not** override the `root` and `nobody` entries created by `fakeNss`.
   Those entries will always exist.
@@ -27,9 +26,8 @@ For more details on how overriding works, see [](#ex-fakeNss-overriding) and [](
 
   _Default value:_ `[]`.
 
-`extraGroupLines` (List of Strings; _optional_)
-
-: A list of lines that will be added to `/etc/group`.
+- `extraGroupLines` (List of Strings; _optional_)
+  : A list of lines that will be added to `/etc/group`.
   Useful if extra groups need to exist in the output of `fakeNss`.
   If `extraGroupLines` is specified, it will **not** override the `root` and `nobody` entries created by `fakeNss`.
   Those entries will always exist.
diff --git a/doc/build-helpers/special/fhs-environments.section.md b/doc/build-helpers/special/fhs-environments.section.md
index e81dbdfdc641..06fa068aba94 100644
--- a/doc/build-helpers/special/fhs-environments.section.md
+++ b/doc/build-helpers/special/fhs-environments.section.md
@@ -6,32 +6,32 @@ It uses Linux' namespaces feature to create temporary lightweight environments w
 Accepted arguments are:
 
 - `name`
-        The name of the environment.
+  : The name of the environment.
 - `pname`
-        The pname of the environment.
+  : The pname of the environment.
 - `version`
-        The version of the environment.
+  : The version of the environment.
 - `executableName`
-        The name of the wrapper executable. Defaults to `pname` if set, or `name` otherwise.
+  : The name of the wrapper executable. Defaults to `pname` if set, or `name` otherwise.
 - `targetPkgs`
-        Packages to be installed for the main host's architecture (i.e. x86_64 on x86_64 installations). Along with libraries binaries are also installed.
+  : Packages to be installed for the main host's architecture (i.e. x86_64 on x86_64 installations). Along with libraries binaries are also installed.
 - `multiPkgs`
-        Packages to be installed for all architectures supported by a host (i.e. i686 and x86_64 on x86_64 installations). Only libraries are installed by default.
+  : Packages to be installed for all architectures supported by a host (i.e. i686 and x86_64 on x86_64 installations). Only libraries are installed by default.
 - `multiArch`
-        Whether to install 32bit multiPkgs into the FHSEnv in 64bit environments
+  : Whether to install 32bit multiPkgs into the FHSEnv in 64bit environments
 - `extraBuildCommands`
-        Additional commands to be executed for finalizing the directory structure.
+  : Additional commands to be executed for finalizing the directory structure.
 - `extraBuildCommandsMulti`
-        Like `extraBuildCommands`, but executed only on multilib architectures.
+  : Like `extraBuildCommands`, but executed only on multilib architectures.
 - `extraOutputsToInstall`
-        Additional derivation outputs to be linked for both target and multi-architecture packages.
+  : Additional derivation outputs to be linked for both target and multi-architecture packages.
 - `extraInstallCommands`
-        Additional commands to be executed for finalizing the derivation with runner script.
+  : Additional commands to be executed for finalizing the derivation with runner script.
 - `runScript`
-        A shell command to be executed inside the sandbox. It defaults to `bash`. Command line arguments passed to the resulting wrapper are appended to this command by default.
-        This command must be escaped; i.e. `"foo app" --do-stuff --with "some file"`. See `lib.escapeShellArgs`.
+  : A shell command to be executed inside the sandbox. It defaults to `bash`. Command line arguments passed to the resulting wrapper are appended to this command by default.
+  This command must be escaped; i.e. `"foo app" --do-stuff --with "some file"`. See `lib.escapeShellArgs`.
 - `profile`
-        Optional script for `/etc/profile` within the sandbox.
+  : Optional script for `/etc/profile` within the sandbox.
 
 You can create a simple environment using a `shell.nix` like this:
 
diff --git a/doc/build-helpers/special/mkshell.section.md b/doc/build-helpers/special/mkshell.section.md
index 15443660c9ff..66c516507ad4 100644
--- a/doc/build-helpers/special/mkshell.section.md
+++ b/doc/build-helpers/special/mkshell.section.md
@@ -27,10 +27,14 @@ pkgs.mkShell {
 
 ## Attributes {#sec-pkgs-mkShell-attributes}
 
-* `name` (default: `nix-shell`). Set the name of the derivation.
-* `packages` (default: `[]`). Add executable packages to the `nix-shell` environment.
-* `inputsFrom` (default: `[]`). Add build dependencies of the listed derivations to the `nix-shell` environment.
-* `shellHook` (default: `""`). Bash statements that are executed by `nix-shell`.
+* `name` (default: `nix-shell`).
+  : Set the name of the derivation.
+* `packages` (default: `[]`).
+  : Add executable packages to the `nix-shell` environment.
+* `inputsFrom` (default: `[]`).
+  : Add build dependencies of the listed derivations to the `nix-shell` environment.
+* `shellHook` (default: `""`).
+  : Bash statements that are executed by `nix-shell`.
 
 ... all the attributes of `stdenv.mkDerivation`.
 
diff --git a/doc/build-helpers/special/vm-tools.section.md b/doc/build-helpers/special/vm-tools.section.md
index 7591f62eb462..f6567dd85012 100644
--- a/doc/build-helpers/special/vm-tools.section.md
+++ b/doc/build-helpers/special/vm-tools.section.md
@@ -22,9 +22,12 @@ If the build fails and Nix is run with the `-K/--keep-failed` option, a script `
 
 ### Attributes {#vm-tools-runInLinuxVM-attributes}
 
-* `preVM` (optional). Shell command to be evaluated *before* the VM is started (i.e., on the host).
-* `memSize` (optional, default `512`). The memory size of the VM in MiB.
-* `diskImage` (optional). A file system image to be attached to `/dev/sda`.
+* `preVM` (optional).
+  : Shell command to be evaluated *before* the VM is started (i.e., on the host).
+* `memSize` (optional, default `512`).
+  : The memory size of the VM in MiB.
+* `diskImage` (optional).
+  : A file system image to be attached to `/dev/sda`.
   Note that currently we expect the image to contain a filesystem, not a full disk image with a partition table etc.
 
 ### Examples {#vm-tools-runInLinuxVM-examples}
@@ -67,9 +70,11 @@ Takes a file, such as an ISO, and extracts its contents into the store.
 
 ### Attributes {#vm-tools-extractFs-attributes}
 
-* `file`. Path to the file to be extracted.
+* `file`.
+  : Path to the file to be extracted.
   Note that currently we expect the image to contain a filesystem, not a full disk image with a partition table etc.
-* `fs` (optional). Filesystem of the contents of the file.
+* `fs` (optional).
+  : Filesystem of the contents of the file.
 
 ### Examples {#vm-tools-extractFs-examples}
 
@@ -136,8 +141,10 @@ A set of functions that build a predefined set of minimal Linux distributions im
 
 ### Attributes {#vm-tools-diskImageFuns-attributes}
 
-* `size` (optional, defaults to `4096`). The size of the image, in MiB.
-* `extraPackages` (optional). A list names of additional packages from the distribution that should be included in the image.
+* `size` (optional, defaults to `4096`).
+  : The size of the image, in MiB.
+* `extraPackages` (optional).
+  : A list names of additional packages from the distribution that should be included in the image.
 
 ### Examples {#vm-tools-diskImageFuns-examples}
 
diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 9e46635c600c..f02f2e22d086 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -78,13 +78,11 @@ It has two modes:
 
 ### Inputs {#tester-lycheeLinkCheck-inputs}
 
-`site` (path or derivation) {#tester-lycheeLinkCheck-param-site}
+- `site` (path or derivation) {#tester-lycheeLinkCheck-param-site}
+  : The path to the files to check.
 
-: The path to the files to check.
-
-`remap` (attribe set, optional) {#tester-lycheeLinkCheck-param-remap}
-
-: An attribute set where the attribute names are regular expressions.
+- `remap` (attribe set, optional) {#tester-lycheeLinkCheck-param-remap}
+  : An attribute set where the attribute names are regular expressions.
   The values should be strings, derivations, or path values.
 
   In the returned check's default configuration, external URLs are only checked when you run the `.online` attribute.
@@ -106,16 +104,14 @@ It has two modes:
   Store paths in the attribute values are automatically prefixed with `file://`, because lychee requires this for paths in the file system.
   If this is a problem, or if you need to control the order in which replacements are performed, use `extraConfig.remap` instead.
 
-`extraConfig` (attribute set) {#tester-lycheeLinkCheck-param-extraConfig}
-
-: Extra configuration to pass to `lychee` in its [configuration file](https://github.com/lycheeverse/lychee/blob/master/lychee.example.toml).
+- `extraConfig` (attribute set) {#tester-lycheeLinkCheck-param-extraConfig}
+  : Extra configuration to pass to `lychee` in its [configuration file](https://github.com/lycheeverse/lychee/blob/master/lychee.example.toml).
   It is automatically [translated](https://nixos.org/manual/nixos/stable/index.html#sec-settings-nix-representable) to TOML.
 
   Example: `{ "include_verbatim" = true; }`
 
-`lychee` (derivation, optional) {#tester-lycheeLinkCheck-param-lychee}
-
-: The `lychee` package to use.
+- `lychee` (derivation, optional) {#tester-lycheeLinkCheck-param-lychee}
+  : The `lychee` package to use.
 
 ## `shellcheck` {#tester-shellcheck}
 
@@ -155,14 +151,14 @@ testers.shellcheck {
 
 ### Inputs {#tester-shellcheck-inputs}
 
-`name` (string, optional)
-: The name of the test.
+- `name` (string, optional)
+  : The name of the test.
   `name` will be required at a future point because it massively improves traceability of test failures, but is kept optional for now to avoid breaking existing usages.
   Defaults to `run-shellcheck`.
   The name of the derivation produced by the tester is `shellcheck-${name}` when `name` is supplied.
 
-`src` (path-like)
-: The path to the shell script(s) to check.
+- `src` (path-like)
+  : The path to the shell script(s) to check.
   This can be a single file or a directory containing shell files.
   All files in `src` will be checked, so you may want to provide `fileset`-based source instead of a whole directory.
 
@@ -209,18 +205,18 @@ testers.shfmt {
 
 ### Inputs {#tester-shfmt-inputs}
 
-`name` (string)
-: The name of the test.
+- `name` (string)
+  : The name of the test.
   `name` is required because it massively improves traceability of test failures.
   The name of the derivation produced by the tester is `shfmt-${name}`.
 
-`src` (path-like)
-: The path to the shell script(s) to check.
+- `src` (path-like)
+  : The path to the shell script(s) to check.
   This can be a single file or a directory containing shell files.
   All files in `src` will be checked, so you may want to provide `fileset`-based source instead of a whole directory.
 
-`indent` (integer, optional)
-: The number of spaces to use for indentation.
+- `indent` (integer, optional)
+  : The number of spaces to use for indentation.
   Defaults to `2`.
   A value of `0` indents with tabs.
 
@@ -355,30 +351,25 @@ testers.testBuildFailure' {
 
 ### Inputs {#tester-testBuildFailurePrime-inputs}
 
-`drv` (derivation)
+- `drv` (derivation)
+  : The failing derivation to wrap with `testBuildFailure`.
 
-: The failing derivation to wrap with `testBuildFailure`.
-
-`name` (string, optional)
-
-: The name of the test.
+- `name` (string, optional)
+  : The name of the test.
   When not provided, this value defaults to `testBuildFailure-${(testers.testBuildFailure drv).name}`.
 
-`expectedBuilderExitCode` (integer, optional)
-
-: The expected exit code of the builder of `drv`.
+- `expectedBuilderExitCode` (integer, optional)
+  : The expected exit code of the builder of `drv`.
   When not provided, this value defaults to `1`.
 
-`expectedBuilderLogEntries` (array of string-like values, optional)
-
-: A list of string-like values which must be found in the builder's log by exact match.
+- `expectedBuilderLogEntries` (array of string-like values, optional)
+  : A list of string-like values which must be found in the builder's log by exact match.
   When not provided, this value defaults to `[ ]`.
 
   NOTE: Patterns and regular expressions are not supported.
 
-`script` (string, optional)
-
-: A string containing additional checks to run.
+- `script` (string, optional)
+  : A string containing additional checks to run.
   When not provided, this value defaults to `""`.
   The result of `testers.testBuildFailure drv` is available through the variable `failed`.
   As an example, the builder's log is at `"$failed/testBuildFailure.log"`.
@@ -466,13 +457,11 @@ This imposes the restriction that arrays and "maps" have values which are string
 
 NOTE: At least one of `expectedArray` and `expectedMap` must be provided.
 
-`name` (string)
-
-: The name of the test.
+- `name` (string)
+  : The name of the test.
 
-`script` (string)
-
-: The singular task of `script` is to populate `actualArray` or `actualMap` (it may populate both).
+- `script` (string)
+  : The singular task of `script` is to populate `actualArray` or `actualMap` (it may populate both).
   To do this, `script` may access the following shell variables:
 
   - `valuesArray` (available when `valuesArray` is provided to the tester)
@@ -482,25 +471,21 @@ NOTE: At least one of `expectedArray` and `expectedMap` must be provided.
 
   While both `expectedArray` and `expectedMap` are in scope during the execution of `script`, they *must not* be accessed or modified from within `script`.
 
-`valuesArray` (array of string-like values, optional)
-
-: An array of string-like values.
+- `valuesArray` (array of string-like values, optional)
+  : An array of string-like values.
   This array may be used within `script`.
 
-`valuesMap` (attribute set of string-like values, optional)
-
-: An attribute set of string-like values.
+- `valuesMap` (attribute set of string-like values, optional)
+  : An attribute set of string-like values.
   This attribute set may be used within `script`.
 
-`expectedArray` (array of string-like values, optional)
-
-: An array of string-like values.
+- `expectedArray` (array of string-like values, optional)
+  : An array of string-like values.
   This array *must not* be accessed or modified from within `script`.
   When provided, `script` is expected to populate `actualArray`.
 
-`expectedMap` (attribute set of string-like values, optional)
-
-: An attribute set of string-like values.
+- `expectedMap` (attribute set of string-like values, optional)
+  : An attribute set of string-like values.
   This attribute set *must not* be accessed or modified from within `script`.
   When provided, `script` is expected to populate `actualMap`.
 
diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 48ed99b2fa36..4331dddf876b 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -29,11 +29,11 @@ runCommandWith :: {
 
 ### Inputs {#trivial-builder-runCommandWith-Inputs}
 
-`name` (String)
-:   The derivation's name, which Nix will append to the store path; see [`mkDerivation`](#sec-using-stdenv).
+- `name` (String)
+  : The derivation's name, which Nix will append to the store path; see [`mkDerivation`](#sec-using-stdenv).
 
-`runLocal` (Boolean)
-:   If set to `true` this forces the derivation to be built locally, not using [substitutes] nor remote builds.
+- `runLocal` (Boolean)
+    : If set to `true` this forces the derivation to be built locally, not using [substitutes] nor remote builds.
     This is intended for very cheap commands (<1s execution time) which can be sped up by avoiding the network round-trip(s).
     Its effect is to set [`preferLocalBuild = true`][preferLocalBuild] and [`allowSubstitutes = false`][allowSubstitutes].
 
@@ -44,14 +44,14 @@ runCommandWith :: {
    is usually the same as `builtins.currentSystem`.
    :::
 
-`stdenv` (Derivation)
-:   The [standard environment](#chap-stdenv) to use, defaulting to `pkgs.stdenv`
+- `stdenv` (Derivation)
+    : The [standard environment](#chap-stdenv) to use, defaulting to `pkgs.stdenv`
 
-`derivationArgs` (Attribute set)
-:   Additional arguments for [`mkDerivation`](#sec-using-stdenv).
+- `derivationArgs` (Attribute set)
+    : Additional arguments for [`mkDerivation`](#sec-using-stdenv).
 
-`buildCommand` (String)
-:   Shell commands to run in the derivation builder.
+- `buildCommand` (String)
+    : Shell commands to run in the derivation builder.
 
     ::: {.note}
     You have to create a file or directory `$out` for Nix to be able to run the builder successfully.
@@ -106,14 +106,14 @@ runCommandLocal :: String -> AttrSet -> String -> Derivation
 
 While the type signature(s) differ from [`runCommandWith`], individual arguments with the same name will have the same type and meaning:
 
-`name` (String)
-:   The derivation's name
+- `name` (String)
+  :   The derivation's name
 
-`derivationArgs` (Attribute set)
-:   Additional parameters passed to [`mkDerivation`]
+- `derivationArgs` (Attribute set)
+  :   Additional parameters passed to [`mkDerivation`]
 
-`buildCommand` (String)
-:   The command(s) run to build the derivation.
+- `buildCommand` (String)
+  :   The command(s) run to build the derivation.
 
 
 ::: {.example #ex-runcommand-simple}
@@ -212,25 +212,20 @@ The "Version" field is hardcoded to the version `makeDesktopItem` currently adhe
 
 The following fields are either required, are of a different type than in the specification, carry specific default values, or are additional fields supported by `makeDesktopItem`:
 
-`name` (String)
+- `name` (String)
+  : The name of the desktop file in the Nix store.
 
-: The name of the desktop file in the Nix store.
+- `type` (String; _optional_)
+  : Default value: `"Application"`
 
-`type` (String; _optional_)
+- `desktopName` (String)
+  : Corresponds to the "Name" field of the specification.
 
-: Default value: `"Application"`
+- `actions` (List of Attribute set; _optional_)
+  : A list of attribute sets {name, exec?, icon?}
 
-`desktopName` (String)
-
-: Corresponds to the "Name" field of the specification.
-
-`actions` (List of Attribute set; _optional_)
-
-: A list of attribute sets {name, exec?, icon?}
-
-`extraConfig` (Attribute set; _optional_)
-
-: Additional key/value pairs to be added verbatim to the desktop file. Attributes need to be prefixed with 'X-'.
+- `extraConfig` (Attribute set; _optional_)
+  : Additional key/value pairs to be added verbatim to the desktop file. Attributes need to be prefixed with 'X-'.
 
 #### Examples {#trivial-builder-makeDesktopItem-examples}
 
@@ -308,44 +303,38 @@ Write a text file to the Nix store.
 
 `writeTextFile` takes an attribute set with the following possible attributes:
 
-`name` (String)
-
-: Corresponds to the name used in the Nix store path identifier.
-
-`text` (String)
+- `name` (String)
+  : Corresponds to the name used in the Nix store path identifier.
 
-: The contents of the file.
+- `text` (String)
+  : The contents of the file.
 
-`executable` (Bool, _optional_)
+- `executable` (Bool, _optional_)
 
-: Make this file have the executable bit set.
+  : Make this file have the executable bit set.
 
   Default: `false`
 
-`destination` (String, _optional_)
-
-: A subpath under the derivation's output path into which to put the file.
+- `destination` (String, _optional_)
+  : A subpath under the derivation's output path into which to put the file.
   Subdirectories are created automatically when the derivation is realised.
 
   By default, the store path itself will be a file containing the text contents.
 
   Default: `""`
 
-`checkPhase` (String, _optional_)
-
-: Commands to run after generating the file.
+- `checkPhase` (String, _optional_)
+  : Commands to run after generating the file.
 
   Default: `""`
 
-`meta` (Attribute set, _optional_)
-
-: Additional metadata for the derivation.
+- `meta` (Attribute set, _optional_)
+  : Additional metadata for the derivation.
 
   Default: `{}`
 
-`allowSubstitutes` (Bool, _optional_)
-
-: Whether to allow substituting from a binary cache.
+- `allowSubstitutes` (Bool, _optional_)
+  : Whether to allow substituting from a binary cache.
   Passed through to [`allowSubstitutes`](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-allowSubstitutes) of the underlying call to `builtins.derivation`.
 
   It defaults to `false`, as running the derivation's simple `builder` executable locally is assumed to be faster than network operations.
@@ -353,9 +342,8 @@ Write a text file to the Nix store.
 
   Default: `false`
 
-`preferLocalBuild` (Bool, _optional_)
-
-: Whether to prefer building locally, even if faster [remote build machines](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-substituters) are available.
+- `preferLocalBuild` (Bool, _optional_)
+  : Whether to prefer building locally, even if faster [remote build machines](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-substituters) are available.
 
   Passed through to [`preferLocalBuild`](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-preferLocalBuild) of the underlying call to `builtins.derivation`.
 
@@ -363,9 +351,8 @@ Write a text file to the Nix store.
 
   Default: `true`
 
-`derivationArgs` (Attribute set, _optional_)
-
-: Extra arguments to pass to the underlying call to `stdenv.mkDerivation`.
+- `derivationArgs` (Attribute set, _optional_)
+  : Extra arguments to pass to the underlying call to `stdenv.mkDerivation`.
 
   Default: `{}`
 
@@ -437,15 +424,12 @@ writeTextFile {
 Write a text file to the Nix store
 
 `writeText` takes the following arguments:
-a string.
 
-`name` (String)
+- `name` (String)
+  : The name used in the Nix store path.
 
-: The name used in the Nix store path.
-
-`text` (String)
-
-: The contents of the file.
+- `text` (String)
+  : The contents of the file.
 
 The store path will include the name, and it will be a file.
 
@@ -478,13 +462,11 @@ Write a text file within a subdirectory of the Nix store.
 
 `writeTextDir` takes the following arguments:
 
-`path` (String)
-
-: The destination within the Nix store path under which to create the file.
+- `path` (String)
+  : The destination within the Nix store path under which to create the file.
 
-`text` (String)
-
-: The contents of the file.
+- `text` (String)
+  : The contents of the file.
 
 The store path will be a directory.
 
@@ -518,13 +500,11 @@ Write an executable script file to the Nix store.
 
 `writeScript` takes the following arguments:
 
-`name` (String)
-
-: The name used in the Nix store path.
-
-`text` (String)
+- `name` (String)
+  : The name used in the Nix store path.
 
-: The contents of the file.
+- `text` (String)
+  : The contents of the file.
 
 The created file is marked as executable.
 The store path will include the name, and it will be a file.
@@ -560,13 +540,11 @@ This is for consistency with the convention of software packages placing executa
 
 `writeScriptBin` takes the following arguments:
 
-`name` (String)
+- `name` (String)
+  : The name used in the Nix store path and within the file created under the store path.
 
-: The name used in the Nix store path and within the file created under the store path.
-
-`text` (String)
-
-: The contents of the file.
+- `text` (String)
+  : The contents of the file.
 
 The created file is marked as executable.
 The file's contents will be put into `/nix/store/<store path>/bin/<name>`.
@@ -601,13 +579,11 @@ Write a Bash script to the store.
 
 `writeShellScript` takes the following arguments:
 
-`name` (String)
-
-: The name used in the Nix store path.
+- `name` (String)
+  : The name used in the Nix store path.
 
-`text` (String)
-
-: The contents of the file.
+- `text` (String)
+  : The contents of the file.
 
 The created file is marked as executable.
 The store path will include the name, and it will be a file.
@@ -644,13 +620,11 @@ Write a Bash script to a "bin" subdirectory of a directory in the Nix store.
 
 `writeShellScriptBin` takes the following arguments:
 
-`name` (String)
-
-: The name used in the Nix store path and within the file generated under the store path.
-
-`text` (String)
+- `name` (String)
+  : The name used in the Nix store path and within the file generated under the store path.
 
-: The contents of the file.
+- `text` (String)
+  : The contents of the file.
 
 The file's contents will be put into `/nix/store/<store path>/bin/<name>`.
 The store path will include the the name, and it will be a directory.
diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
index 0d67eede4d34..96aedc534c59 100644
--- a/doc/languages-frameworks/factor.section.md
+++ b/doc/languages-frameworks/factor.section.md
@@ -186,46 +186,38 @@ This enables the standard pattern for application packages to specify all runtim
 `buildFactorApplication` is a wrapper around `stdenv.mkDerivation` and takes all of its attributes.
 Additional attributes that are understood by `buildFactorApplication`:
 
-*`buildDesc`* (Function or attribute set)
+- *`buildDesc`* (Function or attribute set)
+  : A build description similar to `stdenv.mkDerivation` with the following attributes:
 
-: A build description similar to `stdenv.mkDerivation` with the following attributes:
-
-  `vocabName` (String; _optional_)
-
-  : is the path to the vocabulary to be deployed relative to the source root.
+  - `vocabName` (String; _optional_)
+    : is the path to the vocabulary to be deployed relative to the source root.
     So, directory `foo/` from the example above could be `extra/deep/down/foo`.
     This allows you to maintain Factor's vocabulary hierarchy and distribute the same source tree as a stand-alone application and as a library in the Factor development environment via the `extraVocabs` attribute.
 
-  `binName` (String; _optional_)
-
-  : is the name of the resulting binary in `/bin/`.
+  - `binName` (String; _optional_)
+    : is the name of the resulting binary in `/bin/`.
     It defaults to the last directory component in `vocabName`.
     It is also added as the `meta.mainProgram` attribute to facilitate `nix run`.
 
-  `enableUI` (Boolean; _optional_)
-
-  : is `false` by default.
+  - `enableUI` (Boolean; _optional_)
+    : is `false` by default.
     Set this to `true` when you ship a graphical application.
 
-  `extraLibs` (List; _optional_)
-
-  : adds additional libraries as runtime dependencies.
+  - `extraLibs` (List; _optional_)
+    : adds additional libraries as runtime dependencies.
     Defaults to `[]` and is concatenated with `runtimeLibs` from the used factor-lang package.
     Use `factor-minimal` to minimize the closure of runtime libraries.
 
-  `extraPaths` (List; _optional_)
-
-  : adds additional binaries to the runtime PATH environment variable (without adding their libraries, as well).
+  - `extraPaths` (List; _optional_)
+    : adds additional binaries to the runtime PATH environment variable (without adding their libraries, as well).
     Defaults to `[]` and is concatenated with `defaultBins` and `binPackages` from the used factor-lang package.
     Use `factor-minimal` to minimize the closure of runtime libraries.
 
-  `deployScriptText` (String; _optional_)
-
-  : is the actual deploy Factor file that is executed to deploy the application.
+  - `deployScriptText` (String; _optional_)
+    : is the actual deploy Factor file that is executed to deploy the application.
     You can change it if you need to perform additional computation during deployment.
 
-  `factor-lang` (Package; _optional_)
-
-  : overrides the Factor package to use to deploy this application, which also affects the default library bindings and programs in the runtime PATH.
+  - `factor-lang` (Package; _optional_)
+    : overrides the Factor package to use to deploy this application, which also affects the default library bindings and programs in the runtime PATH.
     It defaults to `factor-lang` when `enableUI` is turned on and `factor-no-gui` when it is turned off.
     Applications that use only Factor libraries without external bindings or programs may set this to `factor-minimal` or `factor-minimal-gui`.
diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index 0e0d44114971..aa6cbd94bc49 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -178,182 +178,178 @@ but uses the underlying `Cabal` library instead.
 
 ### General arguments {#haskell-derivation-args}
 
-`pname`
-: Package name, assumed to be the same as on Hackage (if applicable)
+- `pname`
+  : Package name, assumed to be the same as on Hackage (if applicable)
 
-`version`
-: Packaged version, assumed to be the same as on Hackage (if applicable)
+- `version`
+  : Packaged version, assumed to be the same as on Hackage (if applicable)
 
-`src`
-: Source of the package. If omitted, fetch package corresponding to `pname`
-and `version` from Hackage.
+- `src`
+  : Source of the package. If omitted, fetch package corresponding to `pname` and `version` from Hackage.
 
-`sha256`
-: Hash to use for the default case of `src`.
+- `sha256`
+  : Hash to use for the default case of `src`.
 
-`sourceRoot`, `setSourceRoot`
-: Passed to `stdenv.mkDerivation`; see [“Variables controlling the unpack
-phase”](#variables-controlling-the-unpack-phase).
+- `sourceRoot`, `setSourceRoot`
+  : Passed to `stdenv.mkDerivation`; see [“Variables controlling the unpack phase”](#variables-controlling-the-unpack-phase).
 
-`revision`
-: Revision number of the updated cabal file to fetch from Hackage.
-If `null` (which is the default value), the one included in `src` is used.
+- `revision`
+  : Revision number of the updated cabal file to fetch from Hackage.
+  If `null` (which is the default value), the one included in `src` is used.
 
-`editedCabalFile`
-: `sha256` hash of the cabal file identified by `revision` or `null`.
+- `editedCabalFile`
+  : `sha256` hash of the cabal file identified by `revision` or `null`.
 
-`configureFlags`
-: Extra flags passed when executing the `configure` command of `Setup.hs`.
+- `configureFlags`
+  : Extra flags passed when executing the `configure` command of `Setup.hs`.
 
-`buildFlags`
-: Extra flags passed when executing the `build` command of `Setup.hs`.
+- `buildFlags`
+  : Extra flags passed when executing the `build` command of `Setup.hs`.
 
-`haddockFlags`
-: Extra flags passed to `Setup.hs haddock` when building the documentation.
+- `haddockFlags`
+  : Extra flags passed to `Setup.hs haddock` when building the documentation.
 
-`doCheck`
-: Whether to execute the package's test suite if it has one. Defaults to `true` unless cross-compiling.
+- `doCheck`
+  : Whether to execute the package's test suite if it has one. Defaults to `true` unless cross-compiling.
 
-`doBenchmark`
-: Whether to execute the package's benchmark if it has one. Defaults to `false`.
+- `doBenchmark`
+  : Whether to execute the package's benchmark if it has one. Defaults to `false`.
 
-`doHoogle`
-: Whether to generate an index file for [hoogle][hoogle] as part of
-`haddockPhase` by passing the [`--hoogle` option][haddock-hoogle-option].
-Defaults to `true`.
+- `doHoogle`
+  : Whether to generate an index file for [hoogle][hoogle] as part of `haddockPhase` by passing the [`--hoogle` option][haddock-hoogle-option].
+  Defaults to `true`.
 
-`doHaddockQuickjump`
-: Whether to generate an index for interactive navigation of the HTML documentation.
-Defaults to `true` if supported.
+- `doHaddockQuickjump`
+  : Whether to generate an index for interactive navigation of the HTML documentation.
+  Defaults to `true` if supported.
 
-`doInstallIntermediates`
-: Whether to install intermediate build products (files written to `dist/build`
-by GHC during the build process). With `enableSeparateIntermediatesOutput`,
-these files are instead installed to [a separate `intermediates`
-output.][multiple-outputs] The output can then be passed into a future build of
-the same package with the `previousIntermediates` argument to support
-incremental builds. See [“Incremental builds”](#haskell-incremental-builds) for
-more information. Defaults to `false`.
+- `doInstallIntermediates`
+  : Whether to install intermediate build products (files written to `dist/build`
+  by GHC during the build process). With `enableSeparateIntermediatesOutput`,
+  these files are instead installed to [a separate `intermediates`
+  output.][multiple-outputs] The output can then be passed into a future build of
+  the same package with the `previousIntermediates` argument to support
+  incremental builds. See [“Incremental builds”](#haskell-incremental-builds) for
+  more information. Defaults to `false`.
 
-`enableLibraryProfiling`
-: Whether to enable [profiling][profiling] for libraries contained in the
-package. Enabled by default if supported.
+- `enableLibraryProfiling`
+  : Whether to enable [profiling][profiling] for libraries contained in the
+  package. Enabled by default if supported.
 
-`enableExecutableProfiling`
-: Whether to enable [profiling][profiling] for executables contained in the
-package. Disabled by default.
+- `enableExecutableProfiling`
+  : Whether to enable [profiling][profiling] for executables contained in the
+  package. Disabled by default.
 
-`profilingDetail`
-: [Profiling detail level][profiling-detail] to set. Defaults to `exported-functions`.
+- `profilingDetail`
+  : [Profiling detail level][profiling-detail] to set. Defaults to `exported-functions`.
 
-`enableSharedExecutables`
-: Whether to link executables dynamically. By default, executables are linked statically.
+- `enableSharedExecutables`
+  : Whether to link executables dynamically. By default, executables are linked statically.
 
-`enableSharedLibraries`
-: Whether to build shared Haskell libraries. This is enabled by default unless we are using
-`pkgsStatic` or shared libraries have been disabled in GHC.
+- `enableSharedLibraries`
+  : Whether to build shared Haskell libraries. This is enabled by default unless we are using
+  `pkgsStatic` or shared libraries have been disabled in GHC.
 
-`enableStaticLibraries`
-: Whether to build static libraries. Enabled by default if supported.
+- `enableStaticLibraries`
+  : Whether to build static libraries. Enabled by default if supported.
 
-`enableDeadCodeElimination`
-: Whether to enable linker based dead code elimination in GHC.
-Enabled by default if supported.
+- `enableDeadCodeElimination`
+  : Whether to enable linker based dead code elimination in GHC.
+  Enabled by default if supported.
 
-`enableHsc2hsViaAsm`
-: Whether to pass `--via-asm` to `hsc2hs`. Enabled by default only on Windows.
+- `enableHsc2hsViaAsm`
+  : Whether to pass `--via-asm` to `hsc2hs`. Enabled by default only on Windows.
 
-`hyperlinkSource`
-: Whether to render the source as well as part of the haddock documentation
-by passing the [`--hyperlinked-source` flag][haddock-hyperlinked-source-option].
-Defaults to `true`.
+- `hyperlinkSource`
+  : Whether to render the source as well as part of the haddock documentation
+  by passing the [`--hyperlinked-source` flag][haddock-hyperlinked-source-option].
+  Defaults to `true`.
 
-`isExecutable`
-: Whether the package contains an executable.
+- `isExecutable`
+  : Whether the package contains an executable.
 
-`isLibrary`
-: Whether the package contains a library.
+- `isLibrary`
+  : Whether the package contains a library.
 
-`jailbreak`
-: Whether to execute [jailbreak-cabal][jailbreak-cabal] before `configurePhase`
-to lift any version constraints in the cabal file. Note that this can't
-lift version bounds if they are conditional, i.e. if a dependency is hidden
-behind a flag.
+- `jailbreak`
+  : Whether to execute [jailbreak-cabal][jailbreak-cabal] before `configurePhase`
+  to lift any version constraints in the cabal file. Note that this can't
+  lift version bounds if they are conditional, i.e. if a dependency is hidden
+  behind a flag.
 
-`enableParallelBuilding`
-: Whether to use the `-j` flag to make GHC/Cabal start multiple jobs in parallel.
+- `enableParallelBuilding`
+  : Whether to use the `-j` flag to make GHC/Cabal start multiple jobs in parallel.
 
-`maxBuildCores`
-: Upper limit of jobs to use in parallel for compilation regardless of
-`$NIX_BUILD_CORES`. Defaults to 16 as Haskell compilation with GHC currently
-sees a [performance regression](https://gitlab.haskell.org/ghc/ghc/-/issues/9221)
-if too many parallel jobs are used.
+- `maxBuildCores`
+  : Upper limit of jobs to use in parallel for compilation regardless of
+  `$NIX_BUILD_CORES`. Defaults to 16 as Haskell compilation with GHC currently
+  sees a [performance regression](https://gitlab.haskell.org/ghc/ghc/-/issues/9221)
+  if too many parallel jobs are used.
 
-`doCoverage`
-: Whether to generate and install files needed for [HPC][haskell-program-coverage].
-Defaults to `false`.
+- `doCoverage`
+  : Whether to generate and install files needed for [HPC][haskell-program-coverage].
+  Defaults to `false`.
 
-`doHaddock`
-: Whether to build (HTML) documentation using [haddock][haddock].
-Defaults to `true` if supported.
+- `doHaddock`
+  : Whether to build (HTML) documentation using [haddock][haddock].
+  Defaults to `true` if supported.
 
 `testTargets`
 : Names of the test suites to build and run. If unset, all test suites will be executed.
 
-`preCompileBuildDriver`
-: Shell code to run before compiling `Setup.hs`.
+- `preCompileBuildDriver`
+  : Shell code to run before compiling `Setup.hs`.
 
-`postCompileBuildDriver`
-: Shell code to run after compiling `Setup.hs`.
+- `postCompileBuildDriver`
+  : Shell code to run after compiling `Setup.hs`.
 
-`preHaddock`
-: Shell code to run before building documentation using haddock.
+- `preHaddock`
+  : Shell code to run before building documentation using haddock.
 
-`postHaddock`
-: Shell code to run after building documentation using haddock.
+- `postHaddock`
+  : Shell code to run after building documentation using haddock.
 
-`coreSetup`
-: Whether to only allow core libraries to be used while building `Setup.hs`.
-Defaults to `false`.
+- `coreSetup`
+  : Whether to only allow core libraries to be used while building `Setup.hs`.
+  Defaults to `false`.
 
-`useCpphs`
-: Whether to enable the [cpphs][cpphs] preprocessor. Defaults to `false`.
+- `useCpphs`
+  : Whether to enable the [cpphs][cpphs] preprocessor. Defaults to `false`.
 
-`enableSeparateBinOutput`
-: Whether to install executables to a separate `bin` output. Defaults to `false`.
+- `enableSeparateBinOutput`
+  : Whether to install executables to a separate `bin` output. Defaults to `false`.
 
-`enableSeparateDataOutput`
-: Whether to install data files shipped with the package to a separate `data` output.
-Defaults to `false`.
+- `enableSeparateDataOutput`
+  : Whether to install data files shipped with the package to a separate `data` output.
+  Defaults to `false`.
 
-`enableSeparateDocOutput`
-: Whether to install documentation to a separate `doc` output.
-Is automatically enabled if `doHaddock` is `true`.
+- `enableSeparateDocOutput`
+  : Whether to install documentation to a separate `doc` output.
+  Is automatically enabled if `doHaddock` is `true`.
 
-`enableSeparateIntermediatesOutput`
-: When `doInstallIntermediates` is true, whether to install intermediate build
-products to a separate `intermediates` output. See [“Incremental
-builds”](#haskell-incremental-builds) for more information. Defaults to
-`false`.
+- `enableSeparateIntermediatesOutput`
+  : When `doInstallIntermediates` is true, whether to install intermediate build
+  products to a separate `intermediates` output. See [“Incremental
+  builds”](#haskell-incremental-builds) for more information. Defaults to `false`.
 
-`allowInconsistentDependencies`
-: If enabled, allow multiple versions of the same Haskell package in the
-dependency tree at configure time. Often in such a situation compilation would
-later fail because of type mismatches. Defaults to `false`.
+- `allowInconsistentDependencies`
+  : If enabled, allow multiple versions of the same Haskell package in the
+  dependency tree at configure time. Often in such a situation compilation would
+  later fail because of type mismatches. Defaults to `false`.
 
-`enableLibraryForGhci`
-: Build and install a special object file for GHCi. This improves performance
-when loading the library in the REPL, but requires extra build time and
-disk space. Defaults to `false`.
+- `enableLibraryForGhci`
+  : Build and install a special object file for GHCi. This improves performance
+  when loading the library in the REPL, but requires extra build time and
+  disk space. Defaults to `false`.
 
-`previousIntermediates`
-: If non-null, intermediate build artifacts are copied from this input to
-`dist/build` before performing compiling. See [“Incremental
-builds”](#haskell-incremental-builds) for more information. Defaults to `null`.
+- `previousIntermediates`
+  : If non-null, intermediate build artifacts are copied from this input to
+  `dist/build` before performing compiling. See [“Incremental
+  builds”](#haskell-incremental-builds) for more information. Defaults to `null`.
 
-`buildTarget`
-: Name of the executable or library to build and install.
-If unset, all available targets are built and installed.
+- `buildTarget`
+  : Name of the executable or library to build and install.
+  If unset, all available targets are built and installed.
 
 ### Specifying dependencies {#haskell-derivation-deps}
 
@@ -363,42 +359,42 @@ are grouped by what part of the package they belong to. This helps to reduce the
 dependency closure of a derivation, for example benchmark dependencies are not
 included if `doBenchmark == false`.
 
-`setup*Depends`
-: dependencies necessary to compile `Setup.hs`
+- `setup*Depends`
+  : dependencies necessary to compile `Setup.hs`
 
-`library*Depends`
-: dependencies of a library contained in the package
+- `library*Depends`
+  : dependencies of a library contained in the package
 
-`executable*Depends`
-: dependencies of an executable contained in the package
+- `executable*Depends`
+  : dependencies of an executable contained in the package
 
-`test*Depends`
-: dependencies of a test suite contained in the package
+- `test*Depends`
+  : dependencies of a test suite contained in the package
 
-`benchmark*Depends`
-: dependencies of a benchmark contained in the package
+- `benchmark*Depends`
+  : dependencies of a benchmark contained in the package
 
 The other categorization relates to the way the package depends on the dependency:
 
-`*ToolDepends`
-: Tools we need to run as part of the build process.
-They are added to the derivation's `nativeBuildInputs`.
+- `*ToolDepends`
+  : Tools we need to run as part of the build process.
+  They are added to the derivation's `nativeBuildInputs`.
 
-`*HaskellDepends`
-: Haskell libraries the package depends on.
-They are added to `propagatedBuildInputs`.
+- `*HaskellDepends`
+  : Haskell libraries the package depends on.
+  They are added to `propagatedBuildInputs`.
 
-`*SystemDepends`
-: Non-Haskell libraries the package depends on.
-They are added to `buildInputs`
+- `*SystemDepends`
+  : Non-Haskell libraries the package depends on.
+  They are added to `buildInputs`
 
-`*PkgconfigDepends`
-: `*SystemDepends` which are discovered using `pkg-config`.
-They are added to `buildInputs` and it is additionally
-ensured that `pkg-config` is available at build time.
+- `*PkgconfigDepends`
+  : `*SystemDepends` which are discovered using `pkg-config`.
+  They are added to `buildInputs` and it is additionally
+  ensured that `pkg-config` is available at build time.
 
-`*FrameworkDepends`
-: Apple SDK Framework which the package depends on when compiling it on Darwin.
+- `*FrameworkDepends`
+  : Apple SDK Framework which the package depends on when compiling it on Darwin.
 
 Using these two distinctions, you should be able to categorize most of the dependency
 specifications that are available:
@@ -426,23 +422,23 @@ specifications that are available:
 
 That only leaves the following extra ways for specifying dependencies:
 
-`buildDepends`
-: Allows specifying Haskell dependencies which are added to `propagatedBuildInputs` unconditionally.
+- `buildDepends`
+  : Allows specifying Haskell dependencies which are added to `propagatedBuildInputs` unconditionally.
 
-`buildTools`
-: Like `*ToolDepends`, but are added to `nativeBuildInputs` unconditionally.
+- `buildTools`
+  : Like `*ToolDepends`, but are added to `nativeBuildInputs` unconditionally.
 
-`extraLibraries`
-: Like `*SystemDepends`, but are added to `buildInputs` unconditionally.
+- `extraLibraries`
+  : Like `*SystemDepends`, but are added to `buildInputs` unconditionally.
 
-`pkg-configDepends`
-: Like `*PkgconfigDepends`, but are added to `buildInputs` unconditionally.
+- `pkg-configDepends`
+  : Like `*PkgconfigDepends`, but are added to `buildInputs` unconditionally.
 
-`testDepends`
-: Deprecated, use either `testHaskellDepends` or `testSystemDepends`.
+- `testDepends`
+  : Deprecated, use either `testHaskellDepends` or `testSystemDepends`.
 
-`benchmarkDepends`
-: Deprecated, use either `benchmarkHaskellDepends` or `benchmarkSystemDepends`.
+- `benchmarkDepends`
+  : Deprecated, use either `benchmarkHaskellDepends` or `benchmarkSystemDepends`.
 
 The dependency specification methods in this list which are unconditional
 are especially useful when writing [overrides](#haskell-overriding-haskell-packages)
@@ -612,14 +608,14 @@ environments: `shellFor`, a function exposed by every haskell package set. It
 takes the following arguments and returns a derivation which is suitable as a
 development environment inside `nix-shell`:
 
-`packages`
-: This argument is used to select the packages for which to build the
-development environment. This should be a function which takes a haskell package
-set and returns a list of packages. `shellFor` will pass the used package set to
-this function and include all dependencies of the returned package in the build
-environment. This means you can reuse Nix expressions of packages included in
-nixpkgs, but also use local Nix expressions like this: `hpkgs: [
-(hpkgs.callPackage ./my-project.nix { }) ]`.
+- `packages`
+  : This argument is used to select the packages for which to build the
+  development environment. This should be a function which takes a haskell package
+  set and returns a list of packages. `shellFor` will pass the used package set to
+  this function and include all dependencies of the returned package in the build
+  environment. This means you can reuse Nix expressions of packages included in
+  nixpkgs, but also use local Nix expressions like this: `hpkgs: [
+  (hpkgs.callPackage ./my-project.nix { }) ]`.
 
 `extraDependencies`
 : Extra dependencies, in the form of cabal2nix build attributes. An example use
@@ -632,28 +628,28 @@ your packages' dependencies. Example: `hpkgs: {libraryHaskellDepends =
 This is the place to add packages like `cabal-install`, `doctest` or `hlint`.
 Defaults to `[]`.
 
-`buildInputs`
-: Expects a list of derivations to add as library dependencies, like `openssl`.
-This is rarely necessary as the haskell package expressions usually track system
-dependencies as well. Defaults to `[]`. (see also
-[derivation dependencies](#haskell-derivation-deps))
-
-`withHoogle`
-: If this is true, `hoogle` will be added to `nativeBuildInputs`.
-Additionally, its database will be populated with all included dependencies,
-so you'll be able search through the documentation of your dependencies.
-Defaults to `false`.
-
-`genericBuilderArgsModifier`
-: This argument accepts a function allowing you to modify the arguments passed
-to `mkDerivation` in order to create the development environment. For example,
-`args: { doCheck = false; }` would cause the environment to not include any test
-dependencies. Defaults to `lib.id`.
-
-`doBenchmark`
-: This is a shortcut for enabling `doBenchmark` via `genericBuilderArgsModifier`.
-Setting it to `true` will cause the development environment to include all
-benchmark dependencies which would be excluded by default. Defaults to `false`.
+- `buildInputs`
+  : Expects a list of derivations to add as library dependencies, like `openssl`.
+  This is rarely necessary as the haskell package expressions usually track system
+  dependencies as well. Defaults to `[]`. (see also
+  [derivation dependencies](#haskell-derivation-deps))
+
+- `withHoogle`
+  : If this is true, `hoogle` will be added to `nativeBuildInputs`.
+  Additionally, its database will be populated with all included dependencies,
+  so you'll be able search through the documentation of your dependencies.
+  Defaults to `false`.
+
+- `genericBuilderArgsModifier`
+  : This argument accepts a function allowing you to modify the arguments passed
+  to `mkDerivation` in order to create the development environment. For example,
+  `args: { doCheck = false; }` would cause the environment to not include any test
+  dependencies. Defaults to `lib.id`.
+
+- `doBenchmark`
+  : This is a shortcut for enabling `doBenchmark` via `genericBuilderArgsModifier`.
+  Setting it to `true` will cause the development environment to include all
+  benchmark dependencies which would be excluded by default. Defaults to `false`.
 
 One neat property of `shellFor` is that it allows you to work on multiple
 packages using the same environment in conjunction with
@@ -840,10 +836,10 @@ lib.pipe my-haskell-package [
 
 The base interface for all overriding is the following function:
 
-`overrideCabal f drv`
-: Takes the arguments passed to obtain `drv` to `f` and uses the resulting
-attribute set to update the argument set. Then a recomputed version of `drv`
-using the new argument set is returned.
+- `overrideCabal f drv`
+  : Takes the arguments passed to obtain `drv` to `f` and uses the resulting
+  attribute set to update the argument set. Then a recomputed version of `drv`
+  using the new argument set is returned.
 
 <!--
 TODO(@sternenseemann): ideally we want to be more detailed here as well, but
@@ -861,11 +857,11 @@ for a more detailed description of the effects of the respective arguments.
 
 ##### Packaging Helpers {#haskell-packaging-helpers}
 
-`overrideSrc { src, version } drv`
-: Replace the source used for building `drv` with the path or derivation given
-as `src`. The `version` attribute is optional. Prefer this function over
-overriding `src` via `overrideCabal`, since it also automatically takes care of
-removing any Hackage revisions.
+- `overrideSrc { src, version } drv`
+  : Replace the source used for building `drv` with the path or derivation given
+  as `src`. The `version` attribute is optional. Prefer this function over
+  overriding `src` via `overrideCabal`, since it also automatically takes care of
+  removing any Hackage revisions.
 
 <!-- TODO(@sternenseemann): deprecated
 
@@ -875,8 +871,8 @@ names are given via `list`. The executables need to be using `optparse-applicati
 for this to work.
 -->
 
-`justStaticExecutables drv`
-: Only build and install the executables produced by `drv`, removing everything
+- `justStaticExecutables drv`
+  : Only build and install the executables produced by `drv`, removing everything
   that may refer to other Haskell packages' store paths (like libraries and
   documentation). This dramatically reduces the closure size of the resulting
   derivation. Note that the executables are only statically linked against their
@@ -929,46 +925,46 @@ for this to work.
 
 [164630]: https://github.com/NixOS/nixpkgs/issues/164630
 
-`enableSeparateBinOutput drv`
-: Install executables produced by `drv` to a separate `bin` output. This
-has a similar effect as `justStaticExecutables`, but preserves the libraries
-and documentation in the `out` output alongside the `bin` output with a
-much smaller closure size.
+- `enableSeparateBinOutput drv`
+  : Install executables produced by `drv` to a separate `bin` output. This
+  has a similar effect as `justStaticExecutables`, but preserves the libraries
+  and documentation in the `out` output alongside the `bin` output with a
+  much smaller closure size.
 
-`markBroken drv`
-: Sets the `broken` flag to `true` for `drv`.
+- `markBroken drv`
+  : Sets the `broken` flag to `true` for `drv`.
 
-`markUnbroken drv`, `unmarkBroken drv`
-: Set the `broken` flag to `false` for `drv`.
+- `markUnbroken drv`, `unmarkBroken drv`
+  : Set the `broken` flag to `false` for `drv`.
 
-`doDistribute drv`
-: Updates `hydraPlatforms` so that Hydra will build `drv`. This is
-sometimes necessary when working with versioned packages in
-`haskellPackages` which are not built by default.
+- `doDistribute drv`
+  : Updates `hydraPlatforms` so that Hydra will build `drv`. This is
+  sometimes necessary when working with versioned packages in
+  `haskellPackages` which are not built by default.
 
-`dontDistribute drv`
-: Sets `hydraPlatforms` to `[]`, causing Hydra to skip this package
-altogether. Useful if it fails to evaluate cleanly and is causing
-noise in the evaluation errors tab on Hydra.
+- `dontDistribute drv`
+  : Sets `hydraPlatforms` to `[]`, causing Hydra to skip this package
+  altogether. Useful if it fails to evaluate cleanly and is causing
+  noise in the evaluation errors tab on Hydra.
 
 ##### Development Helpers {#haskell-development-helpers}
 
-`sdistTarball drv`
-: Create a source distribution tarball like those found on Hackage
-instead of building the package `drv`.
+- `sdistTarball drv`
+  : Create a source distribution tarball like those found on Hackage
+  instead of building the package `drv`.
 
-`documentationTarball drv`
-: Create a documentation tarball suitable for uploading to Hackage
-instead of building the package `drv`.
+- `documentationTarball drv`
+  : Create a documentation tarball suitable for uploading to Hackage
+  instead of building the package `drv`.
 
-`buildFromSdist drv`
-: Uses `sdistTarball drv` as the source to compile `drv`. This helps to catch
-packaging bugs when building from a local directory, e.g. when required files
-are missing from `extra-source-files`.
+- `buildFromSdist drv`
+  : Uses `sdistTarball drv` as the source to compile `drv`. This helps to catch
+  packaging bugs when building from a local directory, e.g. when required files
+  are missing from `extra-source-files`.
 
-`failOnAllWarnings drv`
-: Enables all warnings GHC supports and makes it fail the build if any of them
-are emitted.
+- `failOnAllWarnings drv`
+  : Enables all warnings GHC supports and makes it fail the build if any of them
+  are emitted.
 
 <!-- TODO(@sternenseemann):
 `checkUnusedPackages opts drv`
@@ -977,122 +973,122 @@ taken as an input is not used. The `opts` attribute set allows relaxing this
 check.
 -->
 
-`enableDWARFDebugging drv`
-: Compiles the package with additional debug symbols enabled, useful
-for debugging with e.g. `gdb`.
+- `enableDWARFDebugging drv`
+  : Compiles the package with additional debug symbols enabled, useful
+  for debugging with e.g. `gdb`.
 
-`doStrip drv`
-: Sets `doStrip` to `true` for `drv`.
+- `doStrip drv`
+  : Sets `doStrip` to `true` for `drv`.
 
-`dontStrip drv`
-: Sets `doStrip` to `false` for `drv`.
+- `dontStrip drv`
+  : Sets `doStrip` to `false` for `drv`.
 
 <!-- TODO(@sternenseemann): shellAware -->
 
 ##### Trivial Helpers {#haskell-trivial-helpers}
 
-`doJailbreak drv`
-: Sets the `jailbreak` argument to `true` for `drv`.
+- `doJailbreak drv`
+  : Sets the `jailbreak` argument to `true` for `drv`.
 
-`dontJailbreak drv`
-: Sets the `jailbreak` argument to `false` for `drv`.
+- `dontJailbreak drv`
+  : Sets the `jailbreak` argument to `false` for `drv`.
 
-`doHaddock drv`
-: Sets `doHaddock` to `true` for `drv`.
+- `doHaddock drv`
+  : Sets `doHaddock` to `true` for `drv`.
 
-`dontHaddock drv`
-: Sets `doHaddock` to `false` for `drv`. Useful if the build of a package is
-failing because of e.g. a syntax error in the Haddock documentation.
+- `dontHaddock drv`
+  : Sets `doHaddock` to `false` for `drv`. Useful if the build of a package is
+  failing because of e.g. a syntax error in the Haddock documentation.
 
-`doHyperlinkSource drv`
-: Sets `hyperlinkSource` to `true` for `drv`.
+- `doHyperlinkSource drv`
+  : Sets `hyperlinkSource` to `true` for `drv`.
 
-`dontHyperlinkSource drv`
-: Sets `hyperlinkSource` to `false` for `drv`.
+- `dontHyperlinkSource drv`
+  : Sets `hyperlinkSource` to `false` for `drv`.
 
-`doCheck drv`
-: Sets `doCheck` to `true` for `drv`.
+- `doCheck drv`
+  : Sets `doCheck` to `true` for `drv`.
 
-`dontCheck drv`
-: Sets `doCheck` to `false` for `drv`. Useful if a package has a broken,
-flaky or otherwise problematic test suite breaking the build.
+- `dontCheck drv`
+  : Sets `doCheck` to `false` for `drv`. Useful if a package has a broken,
+  flaky or otherwise problematic test suite breaking the build.
 
-`dontCheckIf condition drv`
-: Sets `doCheck` to `false` for `drv`, but only if `condition` applies.
-Otherwise it's a no-op. Useful to conditionally disable tests for a package
-without interfering with previous overrides or default values.
+- `dontCheckIf condition drv`
+  : Sets `doCheck` to `false` for `drv`, but only if `condition` applies.
+  Otherwise it's a no-op. Useful to conditionally disable tests for a package
+  without interfering with previous overrides or default values.
 
 <!-- Purposefully omitting the non-list variants here. They are a bit
 ugly, and we may want to deprecate them at some point. -->
 
-`appendConfigureFlags list drv`
-: Adds the strings in `list` to the `configureFlags` argument for `drv`.
+- `appendConfigureFlags list drv`
+  : Adds the strings in `list` to the `configureFlags` argument for `drv`.
 
-`enableCabalFlag flag drv`
-: Makes sure that the Cabal flag `flag` is enabled in Cabal's configure step.
+- `enableCabalFlag flag drv`
+  : Makes sure that the Cabal flag `flag` is enabled in Cabal's configure step.
 
-`disableCabalFlag flag drv`
-: Makes sure that the Cabal flag `flag` is disabled in Cabal's configure step.
+- `disableCabalFlag flag drv`
+  : Makes sure that the Cabal flag `flag` is disabled in Cabal's configure step.
 
-`appendBuildFlags list drv`
-: Adds the strings in `list` to the `buildFlags` argument for `drv`.
+- `appendBuildFlags list drv`
+  : Adds the strings in `list` to the `buildFlags` argument for `drv`.
 
 <!-- TODO(@sternenseemann): removeConfigureFlag -->
 
-`appendPatches list drv`
-: Adds the `list` of derivations or paths to the `patches` argument for `drv`.
+- `appendPatches list drv`
+  : Adds the `list` of derivations or paths to the `patches` argument for `drv`.
 
 <!-- TODO(@sternenseemann): link dep section -->
 
-`addBuildTools list drv`
-: Adds the `list` of derivations to the `buildTools` argument for `drv`.
+- `addBuildTools list drv`
+  : Adds the `list` of derivations to the `buildTools` argument for `drv`.
 
-`addExtraLibraries list drv`
-: Adds the `list` of derivations to the `extraLibraries` argument for `drv`.
+- `addExtraLibraries list drv`
+  : Adds the `list` of derivations to the `extraLibraries` argument for `drv`.
 
-`addBuildDepends list drv`
-: Adds the `list` of derivations to the `buildDepends` argument for `drv`.
+- `addBuildDepends list drv`
+  : Adds the `list` of derivations to the `buildDepends` argument for `drv`.
 
-`addTestToolDepends list drv`
-: Adds the `list` of derivations to the `testToolDepends` argument for `drv`.
+- `addTestToolDepends list drv`
+  : Adds the `list` of derivations to the `testToolDepends` argument for `drv`.
 
-`addPkgconfigDepends list drv`
-: Adds the `list` of derivations to the `pkg-configDepends` argument for `drv`.
+- `addPkgconfigDepends list drv`
+  : Adds the `list` of derivations to the `pkg-configDepends` argument for `drv`.
 
-`addSetupDepends list drv`
-: Adds the `list` of derivations to the `setupHaskellDepends` argument for `drv`.
+- `addSetupDepends list drv`
+  : Adds the `list` of derivations to the `setupHaskellDepends` argument for `drv`.
 
-`doBenchmark drv`
-: Set `doBenchmark` to `true` for `drv`. Useful if your development
-environment is missing the dependencies necessary for compiling the
-benchmark component.
+- `doBenchmark drv`
+  : Set `doBenchmark` to `true` for `drv`. Useful if your development
+  environment is missing the dependencies necessary for compiling the
+  benchmark component.
 
-`dontBenchmark drv`
-: Set `doBenchmark` to `false` for `drv`.
+- `dontBenchmark drv`
+  : Set `doBenchmark` to `false` for `drv`.
 
-`setBuildTargets drv list`
-: Sets the `buildTarget` argument for `drv` so that the targets specified in `list` are built.
+- `setBuildTargets drv list`
+  : Sets the `buildTarget` argument for `drv` so that the targets specified in `list` are built.
 
-`doCoverage drv`
-: Sets the `doCoverage` argument to `true` for `drv`.
+- `doCoverage drv`
+  : Sets the `doCoverage` argument to `true` for `drv`.
 
-`dontCoverage drv`
-: Sets the `doCoverage` argument to `false` for `drv`.
+- `dontCoverage drv`
+  : Sets the `doCoverage` argument to `false` for `drv`.
 
-`enableExecutableProfiling drv`
-: Sets the `enableExecutableProfiling` argument to `true` for `drv`.
+- `enableExecutableProfiling drv`
+  : Sets the `enableExecutableProfiling` argument to `true` for `drv`.
 
-`disableExecutableProfiling drv`
-: Sets the `enableExecutableProfiling` argument to `false` for `drv`.
+- `disableExecutableProfiling drv`
+  : Sets the `enableExecutableProfiling` argument to `false` for `drv`.
 
-`enableLibraryProfiling drv`
-: Sets the `enableLibraryProfiling` argument to `true` for `drv`.
+- `enableLibraryProfiling drv`
+  : Sets the `enableLibraryProfiling` argument to `true` for `drv`.
 
-`disableLibraryProfiling drv`
-: Sets the `enableLibraryProfiling` argument to `false` for `drv`.
+- `disableLibraryProfiling drv`
+  : Sets the `enableLibraryProfiling` argument to `false` for `drv`.
 
-`disableParallelBuilding drv`
-: Sets the `enableParallelBuilding` argument to `false` for `drv`.
+- `disableParallelBuilding drv`
+  : Sets the `enableParallelBuilding` argument to `false` for `drv`.
 
 #### Library functions in the Haskell package sets {#haskell-package-set-lib-functions}
 
@@ -1106,22 +1102,22 @@ you are working with or – even better – from the `self`/`final` fix point of
 Note: Some functions like `shellFor` that are not intended for overriding per se, are omitted
 in this section. <!-- TODO(@sternenseemann): note about ifd section -->
 
-`cabalSdist { src, name ? ... }`
-: Generates the Cabal sdist tarball for `src`, suitable for uploading to Hackage.
-Contrary to `haskell.lib.compose.sdistTarball`, it uses `cabal-install` over `Setup.hs`,
-so it is usually faster: No build dependencies need to be downloaded, and we can
-skip compiling `Setup.hs`.
+- `cabalSdist { src, name ? ... }`
+  : Generates the Cabal sdist tarball for `src`, suitable for uploading to Hackage.
+  Contrary to `haskell.lib.compose.sdistTarball`, it uses `cabal-install` over `Setup.hs`,
+  so it is usually faster: No build dependencies need to be downloaded, and we can
+  skip compiling `Setup.hs`.
 
-`buildFromCabalSdist drv`
-: Build `drv`, but run its `src` attribute through `cabalSdist` first. Useful for catching
-files necessary for compilation that are missing from the sdist.
+- `buildFromCabalSdist drv`
+  : Build `drv`, but run its `src` attribute through `cabalSdist` first. Useful for catching
+  files necessary for compilation that are missing from the sdist.
 
-`generateOptparseApplicativeCompletions list drv`
-: Generate and install shell completion files for the installed executables whose
-names are given via `list`. The executables need to be using `optparse-applicative`
-for [this to work][optparse-applicative-completions].
-Note that this feature is automatically disabled when cross-compiling, since it
-requires executing the binaries in question.
+- `generateOptparseApplicativeCompletions list drv`
+  : Generate and install shell completion files for the installed executables whose
+  names are given via `list`. The executables need to be using `optparse-applicative`
+  for [this to work][optparse-applicative-completions].
+  Note that this feature is automatically disabled when cross-compiling, since it
+  requires executing the binaries in question.
 
 ## Import-from-Derivation helpers {#haskell-import-from-derivation}
 
@@ -1157,28 +1153,28 @@ This expression should be called with `haskellPackages.callPackage`, which will
 supply [`haskellPackages.mkDerivation`](#haskell-mkderivation) and the Haskell
 dependencies as arguments.
 
-`callCabal2nix name src args`
-: Create a package named `name` from the source derivation `src` using
-  `cabal2nix`.
-
-  `args` are extra arguments provided to `haskellPackages.callPackage`.
+- `callCabal2nix name src args`
+  : Create a package named `name` from the source derivation `src` using
+    `cabal2nix`.
+  
+    `args` are extra arguments provided to `haskellPackages.callPackage`.
 
-`callCabal2nixWithOptions name src opts args`
-: Create a package named `name` from the source derivation `src` using
+- `callCabal2nixWithOptions name src opts args`
+  : Create a package named `name` from the source derivation `src` using
   `cabal2nix`.
-
+  
   `opts` are extra options for calling `cabal2nix`. If `opts` is a string, it
   will be used as extra command line arguments for `cabal2nix`, e.g. `--subpath
   path/to/dir/containing/cabal-file`. Otherwise, `opts` should be an AttrSet
   which can contain the following attributes:
-
-  `extraCabal2nixOptions`
-  : Extra command line arguments for `cabal2nix`.
-
-  `srcModifier`
-  : A function which is used to modify the given `src` instead of the default
+  
+  - `extraCabal2nixOptions`
+    : Extra command line arguments for `cabal2nix`.
+  
+  - `srcModifier`
+    : A function which is used to modify the given `src` instead of the default
     filter.
-
+  
     The default source filter will remove all files from `src` except for
     `.cabal` files and `package.yaml` files.
 
diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index e076984db000..2883d25ef2a3 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -353,17 +353,17 @@ This is to be used together with `importNpmLock.hooks.linkNodeModulesHook` to fa
 
 It accepts an argument with the following attributes:
 
-`npmRoot` (Path; optional)
-: Path to package directory containing the source tree. If not specified, the `package` and `packageLock` arguments must both be specified.
+- `npmRoot` (Path; optional)
+  : Path to package directory containing the source tree. If not specified, the `package` and `packageLock` arguments must both be specified.
 
-`package` (Attrset; optional)
-: Parsed contents of `package.json`, as returned by `lib.importJSON ./my-package.json`. If not specified, the `package.json` in `npmRoot` is used.
+- `package` (Attrset; optional)
+  : Parsed contents of `package.json`, as returned by `lib.importJSON ./my-package.json`. If not specified, the `package.json` in `npmRoot` is used.
 
-`packageLock` (Attrset; optional)
-: Parsed contents of `package-lock.json`, as returned `lib.importJSON ./my-package-lock.json`. If not specified, the `package-lock.json` in `npmRoot` is used.
+- `packageLock` (Attrset; optional)
+  : Parsed contents of `package-lock.json`, as returned `lib.importJSON ./my-package-lock.json`. If not specified, the `package-lock.json` in `npmRoot` is used.
 
-`derivationArgs` (`mkDerivation` attrset; optional)
-: Arguments passed to `stdenv.mkDerivation`
+- `derivationArgs` (`mkDerivation` attrset; optional)
+  : Arguments passed to `stdenv.mkDerivation`
 
 For example:
 
diff --git a/doc/languages-frameworks/octave.section.md b/doc/languages-frameworks/octave.section.md
index 858dd611198f..429400ab4244 100644
--- a/doc/languages-frameworks/octave.section.md
+++ b/doc/languages-frameworks/octave.section.md
@@ -65,18 +65,18 @@ The `buildOctavePackage` does several things to make sure things work properly.
 
 In Octave packages, there are four sets of dependencies that can be specified:
 
-`nativeBuildInputs`
-: Just like other packages, `nativeBuildInputs` is intended for architecture-dependent build-time-only dependencies.
+- `nativeBuildInputs`
+  : Just like other packages, `nativeBuildInputs` is intended for architecture-dependent build-time-only dependencies.
 
-`buildInputs`
-: Like other packages, `buildInputs` is intended for architecture-independent build-time-only dependencies.
+- `buildInputs`
+  : Like other packages, `buildInputs` is intended for architecture-independent build-time-only dependencies.
 
-`propagatedBuildInputs`
-: Similar to other packages, `propagatedBuildInputs` is intended for packages that are required for both building and running of the package.
-See [Symbolic](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/octave-modules/symbolic/default.nix) for how this works and why it is needed.
+- `propagatedBuildInputs`
+  : Similar to other packages, `propagatedBuildInputs` is intended for packages that are required for both building and running of the package.
+  See [Symbolic](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/octave-modules/symbolic/default.nix) for how this works and why it is needed.
 
-`requiredOctavePackages`
-: This is a special dependency that ensures the specified Octave packages are dependent on others, and are made available simultaneously when loading them in Octave.
+- `requiredOctavePackages`
+  : This is a special dependency that ensures the specified Octave packages are dependent on others, and are made available simultaneously when loading them in Octave.
 
 ### Installing Octave Packages {#sssec-installing-octave-packages}
 
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index af951cc3e805..e67374ddd40f 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1310,21 +1310,17 @@ Adding `pytest` is not required, since it is included with `pytestCheckHook`.
 
 `pytestCheckHook` recognizes the following attributes:
 
-`enabledTestPaths` and `disabledTestPaths`
+- `enabledTestPaths` and `disabledTestPaths`
+  :   To specify path globs (files or directories) or test items.
 
-:   To specify path globs (files or directories) or test items.
+- `enabledTests` and `disabledTests`
+  :   To specify keywords for class names or test method names.
 
-`enabledTests` and `disabledTests`
+- `enabledTestMarks` and `disabledTestMarks`
+  :   To specify test marks.
 
-:   To specify keywords for class names or test method names.
-
-`enabledTestMarks` and `disabledTestMarks`
-
-:   To specify test marks.
-
-`pytestFlags`
-
-:   To append additional command-line arguments to `pytest`.
+- `pytestFlags`
+  :   To append additional command-line arguments to `pytest`.
 
 By default, `pytest` automatically discovers which tests to run.
 If tests are explicitly enabled, only those tests will run.
diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index e115d9d103ae..8ab477f0b931 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -26,49 +26,40 @@ In Nixpkgs, these three platforms are defined as attribute sets under the names
 }
 ```
 
-`buildPlatform`
-
-: The "build platform" is the platform on which a package is built. Once someone has a built package, or pre-built binary package, the build platform should not matter and can be ignored.
-
-`hostPlatform`
-
-: The "host platform" is the platform on which a package will be run. This is the simplest platform to understand, but also the one with the worst name.
-
-`targetPlatform`
-
-: The "target platform" attribute is, unlike the other two attributes, not actually fundamental to the process of building software. Instead, it is only relevant for compatibility with building certain specific compilers and build tools. It can be safely ignored for all other packages.
-
-: The build process of certain compilers is written in such a way that the compiler resulting from a single build can itself only produce binaries for a single platform. The task of specifying this single "target platform" is thus pushed to build time of the compiler. The root cause of this is that the compiler (which will be run on the host) and the standard library/runtime (which will be run on the target) are built by a single build process.
-
-: There is no fundamental need to think about a single target ahead of time like this. If the tool supports modular or pluggable backends, both the need to specify the target at build time and the constraint of having only a single target disappear. An example of such a tool is LLVM.
-
-: Although the existence of a "target platform" is arguably a historical mistake, it is a common one: examples of tools that suffer from it are GCC, Binutils, GHC and Autoconf. Nixpkgs tries to avoid sharing in the mistake where possible. Still, because the concept of a target platform is so ingrained, it is best to support it as is.
-
-The exact schema these fields follow is a bit ill-defined due to a long and convoluted evolution, but this is slowly being cleaned up. You can see examples of ones used in practice in `lib.systems.examples`; note how they are not all very consistent. For now, here are few fields can count on them containing:
-
-`system`
-
-: This is a two-component shorthand for the platform. Examples of this would be "x86_64-darwin" and "i686-linux"; see `lib.systems.doubles` for more. The first component corresponds to the CPU architecture of the platform and the second to the operating system of the platform (`[cpu]-[os]`). This format has built-in support in Nix, such as the `builtins.currentSystem` impure string.
-
-`config`
-
-: This is a 3- or 4- component shorthand for the platform. Examples of this would be `x86_64-unknown-linux-gnu` and `aarch64-apple-darwin14`. This is a standard format called the "LLVM target triple", as they are pioneered by LLVM. In the 4-part form, this corresponds to `[cpu]-[vendor]-[os]-[abi]`. This format is strictly more informative than the "Nix host double", as the previous format could analogously be termed. This needs a better name than `config`!
-
-`parsed`
-
-: This is a Nix representation of a parsed LLVM target triple with white-listed components. This can be specified directly, or actually parsed from the `config`. See `lib.systems.parse` for the exact representation.
-
-`libc`
-
-: This is a string identifying the standard C library used. Valid identifiers include "glibc" for GNU libc, "libSystem" for Darwin's Libsystem, and "uclibc" for µClibc. It should probably be refactored to use the module system, like `parse`.
-
-`is*`
-
-: These predicates are defined in `lib.systems.inspect`, and slapped onto every platform. They are superior to the ones in `stdenv` as they force the user to be explicit about which platform they are inspecting. Please use these instead of those.
-
-`platform`
-
-: This is, quite frankly, a dumping ground of ad-hoc settings (it's an attribute set). See `lib.systems.platforms` for examples—there's hopefully one in there that will work verbatim for each platform that is working. Please help us triage these flags and give them better homes!
+- `buildPlatform`
+  : The "build platform" is the platform on which a package is built. Once someone has a built package, or pre-built binary package, the build platform should not matter and can be ignored.
+
+- `hostPlatform`
+  : The "host platform" is the platform on which a package will be run. This is the simplest platform to understand, but also the one with the worst name.
+
+- `targetPlatform`
+  : The "target platform" attribute is, unlike the other two attributes, not actually fundamental to the process of building software. Instead, it is only relevant for compatibility with building certain specific compilers and build tools. It can be safely ignored for all other packages.
+  
+  : The build process of certain compilers is written in such a way that the compiler resulting from a single build can itself only produce binaries for a single platform. The task of specifying this single "target platform" is thus pushed to build time of the compiler. The root cause of this is that the compiler (which will be run on the host) and the standard library/runtime (which will be run on the target) are built by a single build process.
+  
+  : There is no fundamental need to think about a single target ahead of time like this. If the tool supports modular or pluggable backends, both the need to specify the target at build time and the constraint of having only a single target disappear. An example of such a tool is LLVM.
+  
+  : Although the existence of a "target platform" is arguably a historical mistake, it is a common one: examples of tools that suffer from it are GCC, Binutils, GHC and Autoconf. Nixpkgs tries to avoid sharing in the mistake where possible. Still, because the concept of a target platform is so ingrained, it is best to support it as is.
+  
+  The exact schema these fields follow is a bit ill-defined due to a long and convoluted evolution, but this is slowly being cleaned up. You can see examples of ones used in practice in `lib.systems.examples`; note how they are not all very consistent. For now, here are few fields can count on them containing:
+
+- `system`
+  : This is a two-component shorthand for the platform. Examples of this would be "x86_64-darwin" and "i686-linux"; see `lib.systems.doubles` for more. The first component corresponds to the CPU architecture of the platform and the second to the operating system of the platform (`[cpu]-[os]`). This format has built-in support in Nix, such as the `builtins.currentSystem` impure string.
+  
+- `config`
+  : This is a 3- or 4- component shorthand for the platform. Examples of this would be `x86_64-unknown-linux-gnu` and `aarch64-apple-darwin14`. This is a standard format called the "LLVM target triple", as they are pioneered by LLVM. In the 4-part form, this corresponds to `[cpu]-[vendor]-[os]-[abi]`. This format is strictly more informative than the "Nix host double", as the previous format could analogously be termed. This needs a better name than `config`!
+
+- `parsed`
+  : This is a Nix representation of a parsed LLVM target triple with white-listed components. This can be specified directly, or actually parsed from the `config`. See `lib.systems.parse` for the exact representation.
+
+- `libc`
+  : This is a string identifying the standard C library used. Valid identifiers include "glibc" for GNU libc, "libSystem" for Darwin's Libsystem, and "uclibc" for µClibc. It should probably be refactored to use the module system, like `parse`.
+
+- `is*`
+  : These predicates are defined in `lib.systems.inspect`, and slapped onto every platform. They are superior to the ones in `stdenv` as they force the user to be explicit about which platform they are inspecting. Please use these instead of those.
+
+- `platform`
+  : This is, quite frankly, a dumping ground of ad-hoc settings (it's an attribute set). See `lib.systems.platforms` for examples—there's hopefully one in there that will work verbatim for each platform that is working. Please help us triage these flags and give them better homes!
 
 ### Theory of dependency categorization {#ssec-cross-dependency-categorization}
 
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 6851294ddf96..1b3c24ae9f20 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1337,11 +1337,11 @@ patchShebangs [--build | --host] PATH...
 
 ##### Flags {#patch-shebangs.sh-invocation-flags}
 
-`--build`
-: Look up commands available at build time
+- `--build`
+  : Look up commands available at build time
 
-`--host`
-: Look up commands available at run time
+- `--host`
+  : Look up commands available at run time
 
 ##### Examples {#patch-shebangs.sh-invocation-examples}
 
diff --git a/nixos/doc/manual/administration/boot-problems.section.md b/nixos/doc/manual/administration/boot-problems.section.md
index bca4fdc3fb38..92b65ea0df4d 100644
--- a/nixos/doc/manual/administration/boot-problems.section.md
+++ b/nixos/doc/manual/administration/boot-problems.section.md
@@ -2,39 +2,31 @@
 
 If NixOS fails to boot, there are a number of kernel command line parameters that may help you to identify or fix the issue. You can add these parameters in the GRUB boot menu by pressing “e” to modify the selected boot entry and editing the line starting with `linux`. The following are some useful kernel command line parameters that are recognised by the NixOS boot scripts or by systemd:
 
-`boot.shell_on_fail`
+- `boot.shell_on_fail`
+  : Allows the user to start a root shell if something goes wrong in stage 1 of the boot process (the initial ramdisk). This is disabled by default because there is no authentication for the root shell.
 
-: Allows the user to start a root shell if something goes wrong in stage 1 of the boot process (the initial ramdisk). This is disabled by default because there is no authentication for the root shell.
+- `boot.debug1`
+  : Start an interactive shell in stage 1 before anything useful has been done. That is, no modules have been loaded and no file systems have been mounted, except for `/proc` and `/sys`.
 
-`boot.debug1`
+- `boot.debug1devices`
+  : Like `boot.debug1`, but runs stage1 until kernel modules are loaded and device nodes are created. This may help with e.g. making the keyboard work.
 
-: Start an interactive shell in stage 1 before anything useful has been done. That is, no modules have been loaded and no file systems have been mounted, except for `/proc` and `/sys`.
+- `boot.debug1mounts`
+  : Like `boot.debug1` or `boot.debug1devices`, but runs stage1 until all filesystems that are mounted during initrd are mounted (see [neededForBoot](#opt-fileSystems._name_.neededForBoot)). As a motivating example, this could be useful if you've forgotten to set [neededForBoot](#opt-fileSystems._name_.neededForBoot) on a file system.
 
-`boot.debug1devices`
+- `boot.trace`
+  : Print every shell command executed by the stage 1 and 2 boot scripts.
 
-: Like `boot.debug1`, but runs stage1 until kernel modules are loaded and device nodes are created. This may help with e.g. making the keyboard work.
+- `single`
+  : Boot into rescue mode (a.k.a. single user mode). This will cause systemd to start nothing but the unit `rescue.target`, which runs `sulogin` to prompt for the root password and start a root login shell. Exiting the shell causes the system to continue with the normal boot process.
 
-`boot.debug1mounts`
-
-: Like `boot.debug1` or `boot.debug1devices`, but runs stage1 until all filesystems that are mounted during initrd are mounted (see [neededForBoot](#opt-fileSystems._name_.neededForBoot)). As a motivating example, this could be useful if you've forgotten to set [neededForBoot](#opt-fileSystems._name_.neededForBoot) on a file system.
-
-`boot.trace`
-
-: Print every shell command executed by the stage 1 and 2 boot scripts.
-
-`single`
-
-: Boot into rescue mode (a.k.a. single user mode). This will cause systemd to start nothing but the unit `rescue.target`, which runs `sulogin` to prompt for the root password and start a root login shell. Exiting the shell causes the system to continue with the normal boot process.
-
-`systemd.log_level=debug` `systemd.log_target=console`
-
-: Make systemd very verbose and send log messages to the console instead of the journal. For more parameters recognised by systemd, see systemd(1).
+- `systemd.log_level=debug` `systemd.log_target=console`
+  : Make systemd very verbose and send log messages to the console instead of the journal. For more parameters recognised by systemd, see systemd(1).
 
 In addition, these arguments are recognised by the live image only:
 
-`live.nixos.passwd=password`
-
-: Set the password for the `nixos` live user. This can be used for SSH access if there are issues using the terminal.
+- `live.nixos.passwd=password`
+  : Set the password for the `nixos` live user. This can be used for SSH access if there are issues using the terminal.
 
 Notice that for `boot.shell_on_fail`, `boot.debug1`, `boot.debug1devices`, and `boot.debug1mounts`, if you did **not** select "start the new shell as pid 1", and you `exit` from the new shell, boot will proceed normally from the point where it failed, as if you'd chosen "ignore the error and continue".
 
diff --git a/nixos/doc/manual/development/building-parts.chapter.md b/nixos/doc/manual/development/building-parts.chapter.md
index 79ddaa37140b..2c00c071e76c 100644
--- a/nixos/doc/manual/development/building-parts.chapter.md
+++ b/nixos/doc/manual/development/building-parts.chapter.md
@@ -11,9 +11,8 @@ $ nix-build -A config.option
 where `option` is a NixOS option with type "derivation" (i.e. something
 that can be built). Attributes of interest include:
 
-`system.build.toplevel`
-
-:   The top-level option that builds the entire NixOS system. Everything
+- `system.build.toplevel`
+    : The top-level option that builds the entire NixOS system. Everything
     else in your configuration is indirectly pulled in by this option.
     This is what `nixos-rebuild` builds and what `/run/current-system`
     points to afterwards.
@@ -24,17 +23,14 @@ that can be built). Attributes of interest include:
     $ nix-build -A system
     ```
 
-`system.build.manual.manualHTML`
-
-:   The NixOS manual.
-
-`system.build.etc`
+- `system.build.manual.manualHTML`
+  :   The NixOS manual.
 
-:   A tree of symlinks that form the static parts of `/etc`.
+- `system.build.etc`
+  :   A tree of symlinks that form the static parts of `/etc`.
 
-`system.build.initialRamdisk` , `system.build.kernel`
-
-:   The initial ramdisk and kernel of the system. This allows a quick
+- `system.build.initialRamdisk` , `system.build.kernel`
+    : The initial ramdisk and kernel of the system. This allows a quick
     way to test whether the kernel and the initial ramdisk boot
     correctly, by using QEMU's `-kernel` and `-initrd` options:
 
@@ -44,13 +40,11 @@ that can be built). Attributes of interest include:
     $ qemu-system-x86_64 -kernel ./kernel/bzImage -initrd ./initrd/initrd -hda /dev/null
     ```
 
-`system.build.nixos-rebuild` , `system.build.nixos-install` , `system.build.nixos-generate-config`
-
-:   These build the corresponding NixOS commands.
-
-`systemd.units.unit-name.unit`
+- `system.build.nixos-rebuild` , `system.build.nixos-install` , `system.build.nixos-generate-config`
+  :   These build the corresponding NixOS commands.
 
-:   This builds the unit with the specified name. Note that since unit
+- `systemd.units.unit-name.unit`
+    : This builds the unit with the specified name. Note that since unit
     names contain dots (e.g. `httpd.service`), you need to put them
     between quotes, like this:
 
diff --git a/nixos/doc/manual/development/option-declarations.section.md b/nixos/doc/manual/development/option-declarations.section.md
index efccba3da37c..585ec54add63 100644
--- a/nixos/doc/manual/development/option-declarations.section.md
+++ b/nixos/doc/manual/development/option-declarations.section.md
@@ -27,38 +27,33 @@ package.
 
 The function `mkOption` accepts the following arguments.
 
-`type`
-
-:   The type of the option (see [](#sec-option-types)). This
+- `type`
+    : The type of the option (see [](#sec-option-types)). This
     argument is mandatory for nixpkgs modules. Setting this is highly
     recommended for the sake of documentation and type checking. In case it is
     not set, a fallback type with unspecified behavior is used.
 
-`default`
-
-:   The default value used if no value is defined by any module. A
+- `default`
+    : The default value used if no value is defined by any module. A
     default is not required; but if a default is not given, then users
     of the module will have to define the value of the option, otherwise
     an error will be thrown.
 
-`defaultText`
-
-:   A textual representation of the default value to be rendered verbatim in
+- `defaultText`
+    : A textual representation of the default value to be rendered verbatim in
     the manual. Useful if the default value is a complex expression or depends
     on other values or packages.
     Use `lib.literalExpression` for a Nix expression, `lib.literalMD` for
     a plain English description in [Nixpkgs-flavored Markdown](
     https://nixos.org/nixpkgs/manual/#sec-contributing-markup) format.
 
-`example`
-
-:   An example value that will be shown in the NixOS manual.
+- `example`
+    : An example value that will be shown in the NixOS manual.
     You can use `lib.literalExpression` and `lib.literalMD` in the same way
     as in `defaultText`.
 
-`description`
-
-:   A textual description of the option in [Nixpkgs-flavored Markdown](
+- `description`
+    : A textual description of the option in [Nixpkgs-flavored Markdown](
     https://nixos.org/nixpkgs/manual/#sec-contributing-markup) format that will be
     included in the NixOS manual.
 
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index c0add330b72e..972760868ed4 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -10,30 +10,25 @@ Basic types are the simplest available types in the module system. Basic
 types include multiple string types that mainly differ in how definition
 merging is handled.
 
-`types.bool`
-
-:   A boolean, its values can be `true` or `false`.
+- `types.bool`
+    : A boolean, its values can be `true` or `false`.
     All definitions must have the same value, after priorities. An error is thrown in case of a conflict.
 
-`types.boolByOr`
-
-:   A boolean, its values can be `true` or `false`.
+- `types.boolByOr`
+    : A boolean, its values can be `true` or `false`.
     The result is `true` if _any_ of multiple definitions is `true`.
     In other words, definitions are merged with the logical _OR_ operator.
 
-`types.path`
-
-:   A filesystem path that starts with a slash. Even if derivations can be
+- `types.path`
+     : A filesystem path that starts with a slash. Even if derivations can be
      considered as paths, the more specific `types.package` should be preferred.
 
-`types.pathInStore`
-
-:   A path that is contained in the Nix store. This can be a top-level store
+- `types.pathInStore`
+    : A path that is contained in the Nix store. This can be a top-level store
     path like `pkgs.hello` or a descendant like `"${pkgs.hello}/bin/hello"`.
 
-`types.pathWith` { *`inStore`* ? `null`, *`absolute`* ? `null` }
-
-:   A filesystem path. Either a string or something that can be coerced
+- `types.pathWith` { *`inStore`* ? `null`, *`absolute`* ? `null` }
+    : A filesystem path. Either a string or something that can be coerced
     to a string.
 
     **Parameters**
@@ -53,22 +48,19 @@ merging is handled.
       path that is not in the store. Useful for password files that shouldn't be
       leaked into the store.
 
-`types.package`
-
-:   A top-level store path. This can be an attribute set pointing
+- `types.package`
+    : A top-level store path. This can be an attribute set pointing
     to a store path, like a derivation or a flake input.
 
-`types.enum` *`l`*
-
-:   One element of the list *`l`*, e.g. `types.enum [ "left" "right" ]`.
+- `types.enum` *`l`*
+    : One element of the list *`l`*, e.g. `types.enum [ "left" "right" ]`.
     Multiple definitions cannot be merged.
 
     If you want to pair these values with more information, possibly of
     distinct types, consider using a [sum type](#sec-option-types-sums).
 
-`types.anything`
-
-:   A type that accepts any value and recursively merges attribute sets
+- `types.anything`
+    : A type that accepts any value and recursively merges attribute sets
     together. This type is recommended when the option type is unknown.
 
     ::: {#ex-types-anything .example}
@@ -104,9 +96,8 @@ merging is handled.
     ```
     :::
 
-`types.raw`
-
-:   A type which doesn't do any checking, merging or nested evaluation. It
+- `types.raw`
+    : A type which doesn't do any checking, merging or nested evaluation. It
     accepts a single arbitrary value that is not recursed into, making it
     useful for values coming from outside the module system, such as package
     sets or arbitrary data. Options of this type are still evaluated according
@@ -115,16 +106,14 @@ merging is handled.
     should only be used when checking, merging and nested evaluation are not
     desirable.
 
-`types.optionType`
-
-:   The type of an option's type. Its merging operation ensures that nested
+- `types.optionType`
+    : The type of an option's type. Its merging operation ensures that nested
     options have the correct file location annotated, and that if possible,
     multiple option definitions are correctly merged together. The main use
     case is as the type of the `_module.freeformType` option.
 
-`types.attrs`
-
-:   A free-form attribute set.
+- `types.attrs`
+    : A free-form attribute set.
 
     ::: {.warning}
     This type will be deprecated in the future because it doesn't
@@ -135,125 +124,103 @@ merging is handled.
     problems.
     :::
 
-`types.pkgs`
-
-:   A type for the top level Nixpkgs package set.
+- `types.pkgs`
+    : A type for the top level Nixpkgs package set.
 
 ### Numeric types {#sec-option-types-numeric}
 
-`types.int`
+- `types.int`
+    : A signed integer.
 
-:   A signed integer.
-
-`types.ints.{s8, s16, s32}`
-
-:   Signed integers with a fixed length (8, 16 or 32 bits). They go from
+- `types.ints.{s8, s16, s32}`
+    : Signed integers with a fixed length (8, 16 or 32 bits). They go from
     −2^n/2 to
     2^n/2−1 respectively (e.g. `−128` to
     `127` for 8 bits).
 
-`types.ints.unsigned`
-
-:   An unsigned integer (that is >= 0).
-
-`types.ints.{u8, u16, u32}`
+- `types.ints.unsigned`
+    : An unsigned integer (that is >= 0).
 
-:   Unsigned integers with a fixed length (8, 16 or 32 bits). They go
+- `types.ints.{u8, u16, u32}`
+    : Unsigned integers with a fixed length (8, 16 or 32 bits). They go
     from 0 to 2^n−1 respectively (e.g. `0`
     to `255` for 8 bits).
 
-`types.ints.between` *`lowest highest`*
+- `types.ints.between` *`lowest highest`*
+    : An integer between *`lowest`* and *`highest`* (both inclusive).
 
-:   An integer between *`lowest`* and *`highest`* (both inclusive).
+- `types.ints.positive`
+    : A positive integer (that is > 0).
 
-`types.ints.positive`
-
-:   A positive integer (that is > 0).
-
-`types.port`
-
-:   A port number. This type is an alias to
+- `types.port`
+    : A port number. This type is an alias to
     `types.ints.u16`.
 
-`types.float`
-
-:   A floating point number.
+- `types.float`
+    : A floating point number.
 
     ::: {.warning}
     Converting a floating point number to a string with `toString` or `toJSON`
     may result in [precision loss](https://github.com/NixOS/nix/issues/5733).
     :::
 
-`types.number`
-
-:   Either a signed integer or a floating point number. No implicit conversion
+- `types.number`
+    : Either a signed integer or a floating point number. No implicit conversion
     is done between the two types, and multiple equal definitions will only be
     merged if they have the same type.
 
-`types.numbers.between` *`lowest highest`*
-
-:   An integer or floating point number between *`lowest`* and *`highest`* (both inclusive).
-
-`types.numbers.nonnegative`
-
-:   A nonnegative integer or floating point number (that is >= 0).
+- `types.numbers.between` *`lowest highest`*
+    : An integer or floating point number between *`lowest`* and *`highest`* (both inclusive).
 
-`types.numbers.positive`
+- `types.numbers.nonnegative`
+    : A nonnegative integer or floating point number (that is >= 0).
 
-:   A positive integer or floating point number (that is > 0).
+- `types.numbers.positive`
+    : A positive integer or floating point number (that is > 0).
 
 ### String types {#sec-option-types-string}
 
-`types.str`
+- `types.str`
+    : A string. Multiple definitions cannot be merged.
 
-:   A string. Multiple definitions cannot be merged.
-
-`types.separatedString` *`sep`*
-
-:   A string. Multiple definitions are concatenated with *`sep`*, e.g.
+- `types.separatedString` *`sep`*
+    : A string. Multiple definitions are concatenated with *`sep`*, e.g.
     `types.separatedString "|"`.
 
-`types.lines`
-
-:   A string. Multiple definitions are concatenated with a new line
+- `types.lines`
+    : A string. Multiple definitions are concatenated with a new line
     `"\n"`.
 
-`types.commas`
-
-:   A string. Multiple definitions are concatenated with a comma `","`.
+- `types.commas`
+    : A string. Multiple definitions are concatenated with a comma `","`.
 
-`types.envVar`
+- `types.envVar`
+    : A string. Multiple definitions are concatenated with a colon `":"`.
 
-:   A string. Multiple definitions are concatenated with a colon `":"`.
-
-`types.strMatching`
-
-:   A string matching a specific regular expression. Multiple
+- `types.strMatching`
+    : A string matching a specific regular expression. Multiple
     definitions cannot be merged. The regular expression is processed
     using `builtins.match`.
 
 ### Specialised types {#sec-option-types-specialised}
 
-`types.luaInline`
-
-:   A string wrapped using `lib.mkLuaInline`. Allows embedding lua expressions
+- `types.luaInline`
+    : A string wrapped using `lib.mkLuaInline`. Allows embedding lua expressions
     inline within generated lua. Multiple definitions cannot be merged.
 
 ## Submodule types {#sec-option-types-submodule}
 
 Submodules are detailed in [Submodule](#section-option-types-submodule).
 
-`types.submodule` *`o`*
-
-:   A set of sub options *`o`*. *`o`* can be an attribute set, a function
+- `types.submodule` *`o`*
+    : A set of sub options *`o`*. *`o`* can be an attribute set, a function
     returning an attribute set, or a path to a file containing such a
     value. Submodules are used in composed types to create modular
     options. This is equivalent to
     `types.submoduleWith { modules = toList o; shorthandOnlyDefinesConfig = true; }`.
 
-`types.submoduleWith` { *`modules`*, *`specialArgs`* ? {}, *`shorthandOnlyDefinesConfig`* ? false }
-
-:   Like `types.submodule`, but more flexible and with better defaults.
+- `types.submoduleWith` { *`modules`*, *`specialArgs`* ? {}, *`shorthandOnlyDefinesConfig`* ? false }
+    : Like `types.submodule`, but more flexible and with better defaults.
     It has parameters
 
     -   *`modules`* A list of modules to use by default for this
@@ -291,9 +258,8 @@ Submodules are detailed in [Submodule](#section-option-types-submodule).
         requires using a function:
         `the-submodule = { ... }: { options = { ... }; }`.
 
-`types.deferredModule`
-
-:   Whereas `submodule` represents an option tree, `deferredModule` represents
+- `types.deferredModule`
+    : Whereas `submodule` represents an option tree, `deferredModule` represents
     a module value, such as a module file or a configuration.
 
     It can be set multiple times.
@@ -316,20 +282,17 @@ A union of types is a type such that a value is valid when it is valid for at le
 
 If some values are instances of more than one of the types, it is not possible to distinguish which type they are meant to be instances of. If that's needed, consider using a [sum type](#sec-option-types-sums).
 
-`types.either` *`t1 t2`*
-
-:   Type *`t1`* or type *`t2`*, e.g. `with types; either int str`.
+- `types.either` *`t1 t2`*
+    : Type *`t1`* or type *`t2`*, e.g. `with types; either int str`.
     Multiple definitions cannot be merged.
 
-`types.oneOf` \[ *`t1 t2`* ... \]
-
-:   Type *`t1`* or type *`t2`* and so forth, e.g.
+- `types.oneOf` \[ *`t1 t2`* ... \]
+    : Type *`t1`* or type *`t2`* and so forth, e.g.
     `with types; oneOf [ int str bool ]`. Multiple definitions cannot be
     merged.
 
-`types.nullOr` *`t`*
-
-:   `null` or type *`t`*. Multiple definitions are merged according to
+- `types.nullOr` *`t`*
+    : `null` or type *`t`*. Multiple definitions are merged according to
     type *`t`*.
 
 
@@ -340,9 +303,8 @@ Nix does not have a built-in syntax for this pairing of a label and a type or va
 
 If the you're interested in can be distinguished without a label, you may simplify your value syntax with a [union type](#sec-option-types-unions) instead.
 
-`types.attrTag` *`{ attr1 = option1; attr2 = option2; ... }`*
-
-:   An attribute set containing one attribute, whose name must be picked from
+- `types.attrTag` *`{ attr1 = option1; attr2 = option2; ... }`*
+    : An attribute set containing one attribute, whose name must be picked from
     the attribute set (`attr1`, etc) and whose value consists of definitions that are valid for the corresponding option (`option1`, etc).
 
     This type appears in the documentation as _attribute-tagged union_.
@@ -393,14 +355,11 @@ If the you're interested in can be distinguished without a label, you may simpli
 Composed types are types that take a type as parameter. `listOf
    int` and `either int str` are examples of composed types.
 
-`types.listOf` *`t`*
-
-:   A list of *`t`* type, e.g. `types.listOf
-          int`. Multiple definitions are merged with list concatenation.
-
-`types.attrsOf` *`t`*
+- `types.listOf` *`t`*
+    : A list of *`t`* type, e.g. `types.listOf int`. Multiple definitions are merged with list concatenation.
 
-:   An attribute set of where all the values are of *`t`* type. Multiple
+- `types.attrsOf` *`t`*
+    : An attribute set of where all the values are of *`t`* type. Multiple
     definitions result in the joined attribute set.
 
     ::: {.note}
@@ -409,9 +368,8 @@ Composed types are types that take a type as parameter. `listOf
            types.lazyAttrsOf` for a lazy version.
     :::
 
-`types.lazyAttrsOf` *`t`*
-
-:   An attribute set of where all the values are of *`t`* type. Multiple
+- `types.lazyAttrsOf` *`t`*
+    : An attribute set of where all the values are of *`t`* type. Multiple
     definitions result in the joined attribute set. This is the lazy
     version of `types.attrsOf
           `, allowing attributes to depend on each other.
@@ -427,9 +385,8 @@ Composed types are types that take a type as parameter. `listOf
     returned instead for the same `mkIf false` definition.
     :::
 
-`types.attrsWith` { *`elemType`*, *`lazy`* ? false, *`placeholder`* ? "name" }
-
-:   An attribute set of where all the values are of *`elemType`* type.
+- `types.attrsWith` { *`elemType`*, *`lazy`* ? false, *`placeholder`* ? "name" }
+    : An attribute set of where all the values are of *`elemType`* type.
 
     **Parameters**
 
@@ -451,21 +408,17 @@ Composed types are types that take a type as parameter. `listOf
 
       Displays the option as `foo.<id>` in the manual.
 
-
-`types.uniq` *`t`*
-
-:   Ensures that type *`t`* cannot be merged. It is used to ensure option
+- `types.uniq` *`t`*
+    : Ensures that type *`t`* cannot be merged. It is used to ensure option
     definitions are provided only once.
 
-`types.unique` `{ message = m }` *`t`*
-
-:   Ensures that type *`t`* cannot be merged. Prints the message *`m`*, after
+- `types.unique` `{ message = m }` *`t`*
+    : Ensures that type *`t`* cannot be merged. Prints the message *`m`*, after
     the line `The option <option path> is defined multiple times.` and before
     a list of definition locations.
 
-`types.coercedTo` *`from f to`*
-
-:   Type *`to`* or type *`from`* which will be coerced to type *`to`* using
+- `types.coercedTo` *`from f to`*
+    : Type *`to`* or type *`from`* which will be coerced to type *`to`* using
     function *`f`* which takes an argument of type *`from`* and return a
     value of type *`to`*. Can be used to preserve backwards compatibility
     of an option if its type was changed.
@@ -613,9 +566,8 @@ multiple named definitions of the submodule option set
 
 Types are mainly characterized by their `check` and `merge` functions.
 
-`check`
-
-:   The function to type check the value. Takes a value as parameter and
+- `check`
+    : The function to type check the value. Takes a value as parameter and
     return a boolean. It is possible to extend a type check with the
     `addCheck` function ([Example: Adding a type check](#ex-extending-type-check-1)),
     or to fully override the check function
@@ -649,9 +601,8 @@ Types are mainly characterized by their `check` and `merge` functions.
     ```
     :::
 
-`merge`
-
-:   Function to merge the options values when multiple values are set.
+- `merge`
+    : Function to merge the options values when multiple values are set.
     The function takes two parameters, `loc` the option path as a list
     of strings, and `defs` the list of defined values as a list. It is
     possible to override a type merge function for custom needs.
@@ -665,43 +616,36 @@ a new type.
 
 The only required parameter is `name`.
 
-`name`
+- `name`
+  :   A string representation of the type function name.
 
-:   A string representation of the type function name.
-
-`description`
-
-:   Description of the type used in documentation. Give information of
+- `description`
+    : Description of the type used in documentation. Give information of
     the type and any of its arguments.
 
-`check`
-
-:   A function to type check the definition value. Takes the definition
+- `check`
+    : A function to type check the definition value. Takes the definition
     value as a parameter and returns a boolean indicating the type check
     result, `true` for success and `false` for failure.
 
-`merge`
-
-:   A function to merge multiple definitions values. Takes two
+- `merge`
+    : A function to merge multiple definitions values. Takes two
     parameters:
 
-    *`loc`*
-
-    :   The option path as a list of strings, e.g. `["boot" "loader
+    - *`loc`*
+        : The option path as a list of strings, e.g. `["boot" "loader
                  "grub" "enable"]`.
 
-    *`defs`*
-
-    :   The list of sets of defined `value` and `file` where the value
+    - *`defs`*
+        : The list of sets of defined `value` and `file` where the value
         was defined, e.g. `[ {
                  file = "/foo.nix"; value = 1; } { file = "/bar.nix"; value = 2 }
                  ]`. The `merge` function should return the merged value
         or throw an error in case the values are impossible or not meant
         to be merged.
 
-`getSubOptions`
-
-:   For composed types that can take a submodule as type parameter, this
+- `getSubOptions`
+    : For composed types that can take a submodule as type parameter, this
     function generate sub-options documentation. It takes the current
     option prefix as a list and return the set of sub-options. Usually
     defined in a recursive manner by adding a term to the prefix, e.g.
@@ -709,16 +653,14 @@ The only required parameter is `name`.
           elemType.getSubOptions (prefix ++
           ["prefix"])` where *`"prefix"`* is the newly added prefix.
 
-`getSubModules`
-
-:   For composed types that can take a submodule as type parameter, this
+- `getSubModules`
+    : For composed types that can take a submodule as type parameter, this
     function should return the type parameters submodules. If the type
     parameter is called `elemType`, the function should just recursively
     look into submodules by returning `elemType.getSubModules;`.
 
-`substSubModules`
-
-:   For composed types that can take a submodule as type parameter, this
+- `substSubModules`
+    : For composed types that can take a submodule as type parameter, this
     function can be used to substitute the parameter of a submodule
     type. It takes a module as parameter and return the type with the
     submodule options substituted. It is usually defined as a type
@@ -727,40 +669,33 @@ The only required parameter is `name`.
     function should be defined as `m:
           composedType (elemType.substSubModules m)`.
 
-`typeMerge`
-
-:   A function to merge multiple type declarations. Takes the type to
+- `typeMerge`
+    : A function to merge multiple type declarations. Takes the type to
     merge `functor` as parameter. A `null` return value means that type
     cannot be merged.
 
-    *`f`*
-
-    :   The type to merge `functor`.
+    - *`f`*
+        : The type to merge `functor`.
 
     Note: There is a generic `defaultTypeMerge` that work with most of
     value and composed types.
 
-`functor`
-
-:   An attribute set representing the type. It is used for type
+- `functor`
+    : An attribute set representing the type. It is used for type
     operations and has the following keys:
 
-    `type`
+    - `type`
+        : The type function.
 
-    :   The type function.
+    - `wrapped`
+        : Holds the type parameter for composed types.
 
-    `wrapped`
-
-    :   Holds the type parameter for composed types.
-
-    `payload`
-
-    :   Holds the value parameter for value types. The types that have a
+    - `payload`
+        : Holds the value parameter for value types. The types that have a
         `payload` are the `enum`, `separatedString` and `submodule`
         types.
 
-    `binOp`
-
-    :   A binary operation that can merge the payloads of two same
+    - `binOp`
+        : A binary operation that can merge the payloads of two same
         types. Defined as a function that take two payloads as
         parameters and return the payloads merged.
diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
index 736662ad7ed9..f5e81b4e5160 100644
--- a/nixos/doc/manual/development/settings-options.section.md
+++ b/nixos/doc/manual/development/settings-options.section.md
@@ -3,26 +3,26 @@
 Many programs have configuration files where program-specific settings
 can be declared. File formats can be separated into two categories:
 
--   Nix-representable ones: These can trivially be mapped to a subset of
-    Nix syntax. E.g. JSON is an example, since its values like
-    `{"foo":{"bar":10}}` can be mapped directly to Nix:
-    `{ foo = { bar = 10; }; }`. Other examples are INI, YAML and TOML.
-    The following section explains the convention for these settings.
-
--   Non-nix-representable ones: These can't be trivially mapped to a
-    subset of Nix syntax. Most generic programming languages are in this
-    group, e.g. bash, since the statement `if true; then echo hi; fi`
-    doesn't have a trivial representation in Nix.
-
-    Currently there are no fixed conventions for these, but it is common
-    to have a `configFile` option for setting the configuration file
-    path directly. The default value of `configFile` can be an
-    auto-generated file, with convenient options for controlling the
-    contents. For example an option of type `attrsOf str` can be used
-    for representing environment variables which generates a section
-    like `export FOO="foo"`. Often it can also be useful to also include
-    an `extraConfig` option of type `lines` to allow arbitrary text
-    after the autogenerated part of the file.
+- Nix-representable ones: These can trivially be mapped to a subset of
+  Nix syntax. E.g. JSON is an example, since its values like
+  `{"foo":{"bar":10}}` can be mapped directly to Nix:
+  `{ foo = { bar = 10; }; }`. Other examples are INI, YAML and TOML.
+  The following section explains the convention for these settings.
+
+- Non-nix-representable ones: These can't be trivially mapped to a
+  subset of Nix syntax. Most generic programming languages are in this
+  group, e.g. bash, since the statement `if true; then echo hi; fi`
+  doesn't have a trivial representation in Nix.
+
+  Currently there are no fixed conventions for these, but it is common
+  to have a `configFile` option for setting the configuration file
+  path directly. The default value of `configFile` can be an
+  auto-generated file, with convenient options for controlling the
+  contents. For example an option of type `attrsOf str` can be used
+  for representing environment variables which generates a section
+  like `export FOO="foo"`. Often it can also be useful to also include
+  an `extraConfig` option of type `lines` to allow arbitrary text
+  after the autogenerated part of the file.
 
 ## Nix-representable Formats (JSON, YAML, TOML, INI, ...) {#sec-settings-nix-representable}
 
@@ -452,27 +452,25 @@ have a predefined type and string generator already declared under
 []{#pkgs-formats-result}
 These functions all return an attribute set with these values:
 
-`type`
+- `type`
+  : A module system type representing a value of the format
 
-:   A module system type representing a value of the format
+- `lib`
+  : Utility functions for convenience, or special interactions with the format.
+  This attribute is optional. It may contain inside a `types` attribute
+  containing types specific to this format.
 
-`lib`
+- `generate` _`filename jsonValue`_
+  : A function that can render a value of the format to a file. Returns
+  a file path.
 
-:   Utility functions for convenience, or special interactions with the format.
-    This attribute is optional. It may contain inside a `types` attribute
-    containing types specific to this format.
-
-`generate` *`filename jsonValue`*
-
-:   A function that can render a value of the format to a file. Returns
-    a file path.
-
-    ::: {.note}
-    This function puts the value contents in the Nix store. So this
-    should be avoided for secrets.
-    :::
+  ::: {.note}
+  This function puts the value contents in the Nix store. So this
+  should be avoided for secrets.
+  :::
 
 ::: {#ex-settings-nix-representable .example}
+
 ### Module with conventional `settings` option
 
 The following shows a module for an example program that uses a JSON
@@ -534,6 +532,7 @@ in {
   };
 }
 ```
+
 :::
 
 ### Option declarations for attributes {#sec-settings-attrs-options}
@@ -548,7 +547,9 @@ the port, which will enforce it to be a valid integer and make it show
 up in the manual.
 
 ::: {#ex-settings-typed-attrs .example}
+
 ### Declaring a type-checked `settings` attribute
+
 ```nix
 {
   settings = lib.mkOption {
@@ -576,4 +577,5 @@ up in the manual.
   };
 }
 ```
+
 :::
diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 5b08975e5ea4..386065ac1e1f 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -90,22 +90,19 @@ pkgs.testers.runNixOSTest {
 
 There are a few special NixOS options for test VMs:
 
-`virtualisation.memorySize`
+- `virtualisation.memorySize`
+  : The memory of the VM in megabytes.
 
-:   The memory of the VM in megabytes.
+- `virtualisation.vlans`
+  : The virtual networks to which the VM is connected. See
+  [`nat.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/nat.nix)
+  for an example.
 
-`virtualisation.vlans`
-
-:   The virtual networks to which the VM is connected. See
-    [`nat.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/nat.nix)
-    for an example.
-
-`virtualisation.writableStore`
-
-:   By default, the Nix store in the VM is not writable. If you enable
-    this option, a writable union file system is mounted on top of the
-    Nix store to make it appear writable. This is necessary for tests
-    that run Nix operations that modify the store.
+- `virtualisation.writableStore`
+  : By default, the Nix store in the VM is not writable. If you enable
+  this option, a writable union file system is mounted on top of the
+  Nix store to make it appear writable. This is necessary for tests
+  that run Nix operations that modify the store.
 
 For more options, see the module
 [`qemu-vm.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/qemu-vm.nix).
@@ -224,32 +221,30 @@ with foo_running:
 
 `polling_condition` takes the following (optional) arguments:
 
-`seconds_interval`
-
-:   specifies how often the condition should be polled:
-
-```py
-@polling_condition(seconds_interval=10)
-def foo_running():
-    machine.succeed("pgrep -x foo")
-```
-
-`description`
-
-:   is used in the log when the condition is checked. If this is not provided, the description is pulled from the docstring of the function. These two are therefore equivalent:
-
-```py
-@polling_condition
-def foo_running():
-    "check that foo is running"
-    machine.succeed("pgrep -x foo")
-```
-
-```py
-@polling_condition(description="check that foo is running")
-def foo_running():
-    machine.succeed("pgrep -x foo")
-```
+- `seconds_interval`
+  : specifies how often the condition should be polled:
+
+  ```py
+  @polling_condition(seconds_interval=10)
+  def foo_running():
+      machine.succeed("pgrep -x foo")
+  ```
+
+- `description`
+  : is used in the log when the condition is checked. If this is not provided, the description is pulled from the docstring of the function. These two are therefore equivalent:
+
+  ```py
+  @polling_condition
+  def foo_running():
+      "check that foo is running"
+      machine.succeed("pgrep -x foo")
+  ```
+
+  ```py
+  @polling_condition(description="check that foo is running")
+  def foo_running():
+      machine.succeed("pgrep -x foo")
+  ```
 
 ## Adding Python packages to the test script {#ssec-python-packages-in-test-script}
 
diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index 8ee417a108fd..16a43fc34b4d 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -422,7 +422,7 @@ Use the following commands:
 
     BIOS systems
 
-    :   You *must* set the option [](#opt-boot.loader.grub.device) to
+    : You *must* set the option [](#opt-boot.loader.grub.device) to
         specify on which disk the GRUB boot loader is to be installed.
         Without it, NixOS cannot boot.
 
@@ -433,7 +433,7 @@ Use the following commands:
 
     UEFI systems
 
-    :   You must select a boot-loader, either systemd-boot or GRUB. The recommended
+    : You must select a boot-loader, either systemd-boot or GRUB. The recommended
         option is systemd-boot: set the option [](#opt-boot.loader.systemd-boot.enable)
         to `true`. `nixos-generate-config` should do this automatically
         for new configurations when booted in UEFI mode.
