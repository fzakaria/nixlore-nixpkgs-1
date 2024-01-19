From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken behaviour with fetchpatch extraPrefix parameter
Date: Fri, 19 Jan 2024 16:10:03 +0000
Message-ID: <282088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282088
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When passing `extraPrefix` to `fetchpatch` the appended path appears twice.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the following code
2. Fix the hash
3. Realize that the path on the first line is `a/node_modules/@sveltejs/adapter-nodea/node_modules/@sveltejs/adapter-node/files/index.js` instead of `a/node_modules/@sveltejs/adapter-node/files/index.js`

The code:
```nix
fetchpatch {
    url = "https://raw.githubusercontent.com/lucasew/cf-torrent/d9f10fee95cf23a10d9994642040dce39386300f/patches/%40sveltejs%2Badapter-node%2B1.2.3.patch";
    extraPrefix = "node_modules/@sveltejs/adapter-node";
};

```
### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@DavHau @ncfavier @alyssais

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

I am running nixpkgs `cfc3698c31b1fb9cdcf10f36c9643460264d0ca8`
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.3`
 - nixpkgs: `/nix/store/7b7m3p9gc9da6cd7wgyabs3wg1832j0v-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282088
