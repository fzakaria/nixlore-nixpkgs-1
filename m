From: "Xuanwo" <Xuanwo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xh: http version field missing in request on darwin x86_64 release builds
Date: Thu, 29 May 2025 13:06:19 +0000
Message-ID: <412076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412076
X-GitHub-Login: Xuanwo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Hi, I'm here because I'm addressing an issue from the Rust `reqwest` project: https://github.com/seanmonstar/reqwest/issues/2687

In short, since the PR https://github.com/NixOS/nixpkgs/pull/395862, Rust applications have been broken on NixOS. A plain HTTP/1.1 request is striped by macOS to an HTTP/0.9 request, resulting in something like the following:


```
GET /
accept: */*
host: httpforever.com

...
```

I used `xh` to reproduce this issue, but it's not related to xh itself.

Our current findings are:

> - Occurs only on macOS and cannot be reproduced on Linux.
>   - Reproduced on `x86_64 macos 15.5`
>   - Not reproduced on `aarch64 macos 15.4.1`
> - Reproduced both with and without native TLS.
> - Only with Nix and cannot be reproduced using GitHub releases.
>   - Not reproduced on `nixpkgs/release-24.05` and `nixpkgs/release-24.11`
>   - Reproduced `nixpkgs/release-25.05`
> - Only affects HTTP/1.1 and cannot be reproduced when manually using HTTP/1.0.

To be more specific, this issue occurred after https://github.com/NixOS/nixpkgs/pull/395862.

I personally think it might be related to our changes in macOS.

### Steps to reproduce

The minimal reproduce:

- Setup `nix`
- Install `nix build github:NixOS/nixpkgs/release-25.05#xh`
  - `xh` is a simple cli tool that uses `reqwest`
- Start a plain socket `nc -l 11111`
- `xh -v ':11111'`

We expect to see a http/1.1 request been sent, but we only see a http/0.9 request at the `nc` side.

### Expected behaviour

It works as before.

### Screenshots

_No response_

### Relevant log output

```console
❯ nix run github:NixOS/nixpkgs/release-25.05#xh -- -v ':11111'
[42.4 MiB DL] 
GET / HTTP/1.1
Accept: */*
Accept-Encoding: gzip, deflate, br, zstd
Connection: keep-alive
Host: localhost:11111
User-Agent: xh/0.24.1

^C⏎

❯ nc -l 11111
GET / HTTP/1.1
Accept-Encoding: gzip, deflate, br, zstd
User-Agent: xh/0.24.1
Connection: keep-alive
Accept: */*
Host: localhost:11111

❯ nix run --eval-system x86_64-darwin  github:NixOS/nixpkgs/release-25.05#xh -- -v ':11111'
GET / HTTP/1.1
Accept: */*
Accept-Encoding: gzip, deflate, br, zstd
Connection: keep-alive
Host: localhost:11111
User-Agent: xh/0.24.1

^C⏎

❯ nc -l 11111
GET / 
Accept-Encoding: gzip, deflate, br, zstd
User-Agent: xh/0.24.1
Connection: keep-alive
Accept: */*
Host: localhost:11111
```

### Additional context

This issue has been independently reproduced by at least three people.

### System metadata

No related.

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@figsoda @aaronjheng

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412076
