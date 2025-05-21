From: "tsheinen" <tsheinen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mitm-cache: http_proxy env variable should include scheme
Date: Wed, 21 May 2025 01:53:50 +0000
Message-ID: <409256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409256
X-GitHub-Login: tsheinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Unstable (25.05), seems to have been unchanged since mitm-cache was introduced

### Describe the bug
Hi! I noticed this bug while trying to use `gradle.fetchdeps` with a project that resolved dependencies outside of gradle. `gradle.fetchdeps` uses a mitm proxy to cache all requests made when resolving dependencies. It's my understanding that in most (all?) existing uses of mitm-cache it relies on setting `-Dhttp.proxyHost` in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/gradle/setup-hook.sh#L14 and the environmental variable `http_proxy` is set but goes unused. 

I ran into this problem with https://github.com/gotson/komga which resolves npm dependencies during the gradle build. NPM (and curl, wget) expects `http_proxy` to be a full URL -- including the URL scheme. 

I prepended the proxy env variables in https://github.com/NixOS/nixpkgs/blob/c61c8664454f82d8945eaa4c63ecda0540c9866f/pkgs/development/tools/build-managers/gradle/update-deps.nix#L40 with `http://` and it seems to catch and cache correctly the npm deps. 

```
export http_proxy="http://$MITM_CACHE_ADDRESS"
export https_proxy="http://$MITM_CACHE_ADDRESS"
```

I'm somewhat concerned there will be a case where http_proxy is explicitly expected to not include the scheme and they'll be mutually incompatible. However, I couldn't find a counterexample in nixpkgs and it seems most applications I spot-checked expect it to include the scheme. 


cc: @chayleaf (maintainer of mitm-cache)

I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x]  I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x]  I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

#### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409256
