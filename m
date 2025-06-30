From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: update hash to latest changes on 4.6.1 tag
Date: Mon, 30 Jun 2025 18:50:47 +0000
Message-ID: <421152.c3020344032@nixpkgs.nixlore.dev>
In-Reply-To: <421152@nixpkgs.nixlore.dev>
References: <421152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421152#issuecomment-3020344032
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Okay so this was a bit of a rabbit hole, but it turns out archives offered by GitHub can change when new objects get added to the repository, due to a dependency on the abbreviated commit hash length. The change is legitimate, LGTM.

## Details

I still have the old source in my cache, and I downloaded the new one as well (by putting a `builtins.trace` in the package that prints the path of the `src` attribute), Diffoscope finds single-character difference in `version.mk`:

```
--- /nix/store/7qg88j93rrxc2pkfx4drnk5z14hfhzbv-source
+++ /nix/store/0jxn2aykj4a2ab8slyr2ijcxbbcv1kyf-source
│   --- /nix/store/7qg88j93rrxc2pkfx4drnk5z14hfhzbv-source/squashfs-tools
├── +++ /nix/store/0jxn2aykj4a2ab8slyr2ijcxbbcv1kyf-source/squashfs-tools
│ │   --- /nix/store/7qg88j93rrxc2pkfx4drnk5z14hfhzbv-source/squashfs-tools/version.mk
│ ├── +++ /nix/store/0jxn2aykj4a2ab8slyr2ijcxbbcv1kyf-source/squashfs-tools/version.mk
│ │ @@ -1,2 +1,2 @@
│ │ +HASH := d8cb82d98
│ │ -HASH := d8cb82d9
│ │  FULLDATE := 2023-03-25 20:53:37 +0000
│ │ ├── stat {}
│ │ │ @@ -1,8 +1,8 @@
│ │ │  
│ │ │ +  Size: 56        	Blocks: 8          IO Block: 4096   regular file
│ │ │ -  Size: 55        	Blocks: 8          IO Block: 4096   regular file
│ │ │  Device: 0,52	Links: 1
│ │ │  Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │  
│ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```

`d8cb82d98` and by extension `d8cb82d9` are prefixes of `d8cb82d9840330f9344ec37b992595b5d7b44184`, which is the commit that tag `4.6.1` in the squashfs-tools repository points to. So it switched from an 8-character prefix to a 9-character prefix.

The file `squashfs-tools/version.mk` is present in the repository, but [its contents are](https://github.com/plougher/squashfs-tools/blob/d8cb82d9840330f9344ec37b992595b5d7b44184/squashfs-tools/version.mk):

```
HASH := $Format:%h$
FULLDATE := $Format:%ci$
```

From GitHub documentation, [GitHub uses `git archive` to generate the archives](https://docs.github.com/en/repositories/working-with-files/using-files/downloading-source-code-archives#overview-of-source-code-archives). [From the `git-archive` docs](https://git-scm.com/docs/git-archive#Documentation/git-archive.txt-export-subst), this command will expand placeholders if the `export-subst` attribute it set in `.gitattributes` for the file. It turns out, [it is set for `version.mk`](https://github.com/plougher/squashfs-tools/blob/d8cb82d9840330f9344ec37b992595b5d7b44184/.gitattributes#L1). And indeed, it will [replace placeholders in the same way as `git-log`](https://git-scm.com/docs/gitattributes#_export_subst), [where `%h` is the abbreviated commit hash](https://git-scm.com/docs/git-log#Documentation/git-log.txt-h).

[The length of the abbreviated commit hash varies according to the number of objects in the repository.](https://git-scm.com/docs/pretty-formats#Documentation/pretty-formats.txt-emdescribeltoptionsgtem) So it is plausible that the archive switched from 8 to 9 characters: there was a new squashfs-tools release recently, so the repository now contains more objects, and that may have pushed it over the limit.

**Edit:** It turns out this is a known issue, and it’s an instance of #84312.
