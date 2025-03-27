From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.testEqualContents: Fix diffoscope false positive
Date: Thu, 27 Mar 2025 17:19:58 +0000
Message-ID: <393381.rc2017216579@nixpkgs.nixlore.dev>
In-Reply-To: <393381.rc2014070688@nixpkgs.nixlore.dev>
References: <393381@nixpkgs.nixlore.dev> <393381.rc2014070688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393381#discussion_r2017216579
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -54,19 +54,46 @@
>    } ''
>      echo "Checking:"
>      printf '%s\n' "$assertion"
> -    if ! diffoscope --no-progress --text-color=always --exclude-directory-metadata=no -- "$actual" "$expected"
> +    # --exclude-directory-metadata=yes: This reports false positives such as the internal directory sizes,
> +    # so we work around this by excluding the directory metadata, and then checking the executable bits later.

Looks like permissions are set in [canonicaliseTimestampAndPermissions](https://github.com/NixOS/nix/blob/a26a15d05c5ac198c369a830acc063c7524e04db/src/libstore/posix-fs-canonicalise.cc#L24-L30) and `0444` is not updated to `0555` for directories.

E.g. `0554` is canonicalized, but not `0444`.
```
$ nix build -L --impure --expr 'with import ./. { };
let
  script = "mkdir -p $out/foo && touch $out/foo/bar && chmod o-x $out/foo";
  badDir = runCommand "bad-directory-permissions" { } script;
in runCommand "cat-file" { inherit badDir; } "stat $badDir/foo && cat $badDir/foo/bar && touch $out"'
cat-file>   File: /nix/store/42fsalzfn075vhhxbmrvbma37v3wf5wz-bad-directory-permissions/foo
cat-file>   Size: 6             Blocks: 0          IO Block: 4096   directory
cat-file> Device: 0,33  Inode: 242782051   Links: 1
cat-file> Access: (0555/dr-xr-xr-x)  Uid: (65534/  nobody)   Gid: (65534/ nogroup)
cat-file> Access: 2025-03-27 17:18:14.000000000 +0000
cat-file> Modify: 1970-01-01 00:00:01.000000000 +0000
cat-file> Change: 2025-03-27 17:18:14.682332844 +0000
cat-file>  Birth: 2025-03-27 17:18:14.682332844 +0000
```
Perhaps
```diff
-if (mode != 0444 && mode != 0555) {
+bool is_dir = S_ISDIR(st.st_mode);
+if ((mode != 0444 || is_dir) && mode != 0555) {
     mode = (st.st_mode & S_IFMT)
          | 0444
-         | (st.st_mode & S_IXUSR ? 0111 : 0);
+         | (st.st_mode & S_IXUSR || is_dir ? 0111 : 0);
     if (chmod(path.c_str(), mode) == -1)
         throw SysError("changing mode of '%1%' to %2$o", path, mode);
     }
```
