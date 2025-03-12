From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs_latest.pkgs.pnpm: wrapped with older nodejs
Date: Wed, 12 Mar 2025 17:50:33 +0000
Message-ID: <389299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389299
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I was investigating a warning from a devShell 
` WARN  Unsupported engine: wanted: {"node":">=23"} (current: {"node":"v22.14.0","pnpm":"10.6.1"})`
while my buildInput was `pkgs.nodejs_23.pkgs.pnpm`.


### Steps to reproduce

And indeed, the executable shebang references nodejs_22:
```
➜ head $(which pnpm)
#!/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node
const [major, minor] = process.version.slice(1).split('.')
```

I found this https://github.com/NixOS/nixpkgs/issues/250427 but I did not understand the conclusion. It doesn't seem like the correct behavior ? 

I tried to build a package at random:
```
➜ head $(nix-build -A nodejs_23.pkgs.alex)/bin/alex         
#!/nix/store/26sdnhgk7jw7aidxx9qr3j5yv9hyfz8v-nodejs-23.9.0/bin/node
```
and it was wrapped with node 23 so seems like this is what is expected and pnpm packaging is the faulty one.

### Expected behaviour

pkgs.nodejs_23.pkgs.pnpm should have node 23 in its shebang, not node22

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

nixos-unstable

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389299
