From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-docker doesn't work as expected for multi-arch images
Date: Tue, 23 Jan 2024 05:40:28 +0000
Message-ID: <283098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283098
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the digest returned by `nix-prefetch-docker` points to the manifest list if it exists (which is true for multi-arch images), even though the `--os` and `--arch` parameters are passed:

### Steps To Reproduce
```shell
$ nix run nixpkgs#nix-prefetch-docker -- --image-name nixos/nix --image-tag 2.19.3 --arch amd64 --os linux
(some output removed for clarity)
-> ImageDigest: sha256:498fa2d7f2b5cb3891a4edf20f3a8f8496e70865099ba72540494cd3e2942634
(some output removed for clarity)
```

This digest points to the manifest list: https://hub.docker.com/layers/nixos/nix/2.19.3/images/sha256-498fa2d7f2b5cb3891a4edf20f3a8f8496e70865099ba72540494cd3e2942634
The actual digest for the `amd64` image is `sha256:b8ea88f763f33dfda2317b55eeda3b1a4006692ee29e60ee54ccf6d07348c598`: https://hub.docker.com/layers/nixos/nix/2.19.3/images/sha256-b8ea88f763f33dfda2317b55eeda3b1a4006692ee29e60ee54ccf6d07348c598

### Expected behavior
The digest for the proper architecture should be returned instead.

### Notify maintainers

@roberth 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283098
