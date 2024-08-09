From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tabby (ai coding assistant) segmentation fault
Date: Fri, 09 Aug 2024 21:41:40 +0000
Message-ID: <333538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333538
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying this command tabby segfaults:
```
$ tabby serve --model TabbyML/StarCoder-1B
2024-08-09T21:36:29.342833Z  INFO tabby::serve: crates/tabby/src/serve.rs:116: Starting server, this might take a few minutes...
Segmentation fault (core dumped)
```

### Steps To Reproduce
I have a flake-based system. I tried installing tabby with the following variants:
```
tabby
```
```
(tabby.override { acceleration = "cuda"; })
```
```
((tabby.override { acceleration = "cuda"; }).overrideAttrs (oldAttrs: rec {
  version = "0.15.0";
}))
```
```
(tabby.overrideAttrs (oldAttrs: rec {
  version = "0.15.0";
}))
```

All lead to segmentation fault.

### Expected behavior
I'd like to avoid the segfault. Any suggestion on debugging?

### Notify maintainers
@ghthor 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.215, NixOS, 24.05 (Uakari), 24.05.20240427.58a1abd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/801l7gvdz7yaibhjsxqx82sc7zkakjbq-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333538
