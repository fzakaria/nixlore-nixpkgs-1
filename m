From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nuget-to-nix silently fails, making updating dotnet packages impossible
Date: Fri, 02 Aug 2024 01:04:54 +0000
Message-ID: <331648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331648
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The changes made in https://github.com/NixOS/nixpkgs/pull/327651 cause `nuget-to-nix` fail on my system.
Please do check that it also fails for you.

### Steps To Reproduce
Steps to reproduce the behavior:
1. try to regenerate any dotnet package's deps:
  e.g. run `$(NIXPKGS_ALLOW_UNFREE=1 nix-build -A osu-lazer.fetch-deps)`
3. see that it stops after saying `Writing lockfile...` (which is not the final thing it shoud output)

### Expected behavior
The lockfile gets generated

### Cause
This probably didn't happen to the people testing out if this worked, so I'm wondering what I might be doing differently.

AFAICT the issue was with the call to `curl`. The command returns an exit code of `23`, but it still outputs the result to the console.

The issue was probably this:
https://stackoverflow.com/questions/16703647/why-does-curl-return-error-23-failed-writing-body

I have a fix that works for me:
```patch
diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
index 2754bfc32d7b..205e788f487f 100755
--- a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
+++ b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
@@ -33,9 +33,8 @@ for index in "${sources[@]}"; do

     remote_sources+=($index)

-    base_address=$(
-    curl --compressed --netrc -fsL "$index" | \
-      jq -r '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"')
+    json=$(curl --compressed --netrc -fsL "$index" || true)
+    base_address=$(echo "$json" | jq -r '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"')
     if [[ ! "$base_address" == */ ]]; then
       base_address="$base_address/"
     fi
```
### Notify maintainers
@corngood

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331648
