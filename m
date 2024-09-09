From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Mon, 09 Sep 2024 17:02:43 +0000
Message-ID: <338264.c2338628191@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2338628191
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have [mitm-cache](https://github.com/chayleaf/mitm-cache) that is used for Gradle stuff now. Although yes, it’s a bit of a last‐resort option.

This looks useful! But I agree, this is probably a method of last resort.

> I will see if the hash has changed for x86_64-linux.

Turns out it has changed! Here's a truncated output of the diffs:

```
diff -aur /nix/store/vlpyy8np9dc22sar4ffgsy89mfdy1f6v-bazel_deps/vendor_dir/rules_go~~go_sdk~go_default_sdk/versions.json /nix/store/8zyi4njh8ypd3062yl827lj055lmdlh8-bazel_deps/vendor_dir/rules_go~~go_sdk~go_default_sdk/versions.json
--- /nix/store/vlpyy8np9dc22sar4ffgsy89mfdy1f6v-bazel_deps/vendor_dir/rules_go~~go_sdk~go_default_sdk/versions.json	1969-12-31 19:00:01.000000000 -0500
+++ /nix/store/8zyi4njh8ypd3062yl827lj055lmdlh8-bazel_deps/vendor_dir/rules_go~~go_sdk~go_default_sdk/versions.json	1969-12-31 19:00:01.000000000 -0500
@@ -1,443 +1,5 @@
 [
  {
-  "version": "go1.23.1",
-  "stable": true,
-  "files": [
-   {
-    "filename": "go1.23.1.src.tar.gz",
-    "os": "",
-    "arch": "",
-    "version": "go1.23.1",
-    "sha256": "6ee44e298379d146a5e5aa6b1c5b5d5f5d0a3365eabdd70741e6e21340ec3b0d",
-    "size": 28164249,
-    "kind": "source"
-   },
-   {
-    "filename": "go1.23.1.aix-ppc64.tar.gz",
-    "os": "aix",
-    "arch": "ppc64",
-    "version": "go1.23.1",
-    "sha256": "f17f2791717c15728ec63213a014e244c35f9c8846fb29f5a1b63d0c0556f756",
-    "size": 71524604,
-    "kind": "archive"
-   },
...
-   {
-    "filename": "go1.22.7.windows-arm64.msi",
-    "os": "windows",
-    "arch": "arm64",
-    "version": "go1.22.7",
-    "sha256": "3462f2b0fbe993dd63e064d1bbf135fff9e42ed9eda4af9f175bcad9283a9220",
-    "size": 60579840,
-    "kind": "installer"
-   },
-   {
-    "filename": "go1.22.7.windows-arm.zip",
-    "os": "windows",
-    "arch": "armv6l",
-    "version": "go1.22.7",
-    "sha256": "0c0df30ef52ebf58284af7148791c2b48bdb379cd8872c211abe57bb4e9b5b3f",
-    "size": 74163036,
-    "kind": "archive"
-   },
-   {
-    "filename": "go1.22.7.windows-arm.msi",
-    "os": "windows",
-    "arch": "armv6l",
-    "version": "go1.22.7",
-    "sha256": "0f622b140e02ffed9c33b21d2e1eb18a1c1ce43e98852061efdbcc37902a6d51",
-    "size": 61313024,
-    "kind": "installer"
-   }
-  ]
  },
  {
   "version": "go1.22.6",
```

This leads us to [here](https://github.com/bazelbuild/rules_go/blob/fb5f09191c968817d149ddf296c526289dd15219/go/private/sdk.bzl#L85-L91) in `rules_go`:

```
        ctx.download(
            url = [
                "https://go.dev/dl/?mode=json&include=all",
                "https://golang.google.cn/dl/?mode=json&include=all",
            ],
            output = "versions.json",
        )
```

...and it makes perfect sense for why this is not reproducible. It may be the case that after `bazel vendor` we no longer need this, but it may also be the case that we do, so we can remove it or vendor it directly. But this is a good example of why I was a bit hesitant about upgrading Bazel 7 in place here. I think the ultimate decision to upgrade in place is still the correct one, but there are likely a number of places where this may need some attention and remediation for a while.
