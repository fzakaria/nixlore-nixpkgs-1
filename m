From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apgdiff: seems to have wrong version (should be 2.7.0, reports 2.4.1-SNAPSHOT)
Date: Mon, 06 May 2024 07:50:05 +0000
Message-ID: <309487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309487
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The derivation for `apgdiff` has a version attribute of `2.7.0` as you can see here:

https://github.com/NixOS/nixpkgs/blob/f706330741f27347e20952db55895fb7f9f642b9/pkgs/development/tools/database/apgdiff/default.nix#L8-L12

But when you build it and run `apgdiff --version`, it prints an older version: `2.4.1-SNAPSHOT`.

This seems to be because the derivation downloads a jar file that's directly checked into the `apgdiff` repo (weird!). This seems to be a mistake of some kind in the `apgdiff` repo itself.

### Steps To Reproduce

```
> wget https://github.com/fordfrog/apgdiff/raw/release_2.7.0/releases/apgdiff-2.7.0.jar
> java -jar apgdiff-2.7.0.jar --version
Version: 2.4.1-SNAPSHOT
```

### Additional context

I think it would be better to build the package from source, rather than rely on the (possibly suspect) jar file checked into the repo.

Building from source would also make it easier to pick up changes from upstream, as we wouldn't have to rely on the maintainers to provide these jar files. (There are currently some improvements to support PostgreSQL 16, for example.)

### Notify maintainers

@Misterio77

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309487
