From: "ericbn" <ericbn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: zimfw 1.14.0
Date: Mon, 07 Oct 2024 01:32:28 +0000
Message-ID: <346983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346983
X-GitHub-Login: ericbn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: zimfw
- Latest released version: 1.14.0

- Current version on the unstable channel: 1.14.0
- Current version on the stable/release channel: 1.13.1

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

Hi @joedevivo. I'm the maintainer if zimfw and I'm thankful to find a zimfw package being maintained here.

I see that the package upgrade to 1.14.0 here was done [automatically](https://github.com/NixOS/nixpkgs/commit/94e90e895a76ce58b8286cb02262059049c10820), but I just want to let you know that starting with zimfw [1.14.0](https://github.com/zimfw/zimfw/releases/tag/v1.14.0), the zimfw.zsh script now works even when it's outside `ZIM_HOME`.

This is what is mentioned in our release notes:

> * Allow zimfw.zsh to exist anywhere else, not only inside `ZIM_HOME`. This enables installing the zimfw.zsh script independently with a package manager.

[This](https://github.com/zimfw/zimfw/commit/76164d62179dc58a487e3e493d4167e80fa9795f) is the commit where this changed.

So I believe the following can be removed from the packaging code, since it should not be substituting anything anymore:
```diff
-  ## `~/.cache/zim` is a good place for that. The problem is that zim also
-  ## looks for `zimfw.zsh` there, so we're going to tell it here to look for
-  ## the `zimfw.zsh` where we currently are.
-  postFixup = ''
-    substituteInPlace $out/zimfw.zsh \
-      --replace "\''${ZIM_HOME}/zimfw.zsh" "$out/zimfw.zsh" \
-      --replace "\''${(q-)ZIM_HOME}/zimfw.zsh" "$out/zimfw.zsh"
-  '';
+  ## `~/.cache/zim` is a good place for that.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346983
