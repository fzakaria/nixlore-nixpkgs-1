From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: no easy/convenient way to build from a fork or untagged commit
Date: Wed, 11 Jun 2025 21:19:32 +0000
Message-ID: <415969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415969
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If found some different issues when trying to build k3s from a fork.

Currently the [`builder.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/k3s/builder.nix) does not support overriding the `k3sRepo`.

As `k3sCommit` is not used for `fetchgit` one can only set `k3sVersion` to get a different version.

If the k3s fork is a "true" github fork, we can use the commit sha as the `k3sVersion` parameter. This fails at multiple locations:
We call `./scripts/package-cli` which calls [`./scripts/version.sh`](https://github.com/k3s-io/k3s/blob/12b0a492a53a8c04d7a1c493aa22d06df0644280/scripts/version.sh#L72) and fails with:
```
Tagged version 'vd4dd0ee910b05af0a83de78b4acb52071917f8bb' does not match expected version 'v1.31.9[+-]*'
```
This can be "fixed" by setting `DRONE_COMMIT` to `${k3sVersion}`. Then the `installCheckPhase` fails. After removing the version check, the package successfully builds, but if executing `k3s server` it crashes with:
```
panic: version string "vd4dd0ee910b05af0a83de78b4acb52071917f8bb" doesn't match expected regular expression: "^v(\d+\.\d+\.\d+)"
```

From what I can tell our `versionldflags` is not applied to everything. `scripts/package-cli` sets it's own version `LDFLAGS` right before it calls `go build`.

The smallest change is this:
```diff
diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index e2662f989452..c8be90af6217 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -206,7 +206,7 @@ let
   # k3s build.
   k3sRepo = fetchgit {
     url = "https://github.com/k3s-io/k3s";
-    rev = "v${k3sVersion}";
+    rev = "v${k3sCommit}";
     sha256 = k3sRepoSha256;
   };
```

with this we can just pass every parameter like normal (`k3sVersion` a actual valid semver and `k3sCommit` an actual commit sha), but we always use the commit instead of a tagged version. Everything builds and nothing crashes because of some weird versions 😅 

`k3sVersion` still needs to match (without the `-k3s*` suffix) the `k8s.io/kubernetes` version from the `go.mod`, otherwise the check from `scripts/version.sh` fails again 🙃

---

What are the actual things that we could improve?
- allow overriding the entire `k3sRepo`
- allow overriding `k3sVersion`, `k3sCommit`, ... (with `k3s.override` instead of needing to call `builder.nix` with the whole `versions.nix`, would be very helpful for cases where I just want to quickly test a specific commit)

I'm not sure if this can already be achieved. So it might just be a lack of knowledge on my end, but I'll gladly extend the docs once I know more.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415969
