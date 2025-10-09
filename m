From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Thu, 09 Oct 2025 14:50:28 +0000
Message-ID: <421125.rc2417061540@nixpkgs.nixlore.dev>
In-Reply-To: <421125.patch.87977474f180@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.patch.87977474f180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2417061540
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix

I think here `type == "gem"` part should be covered by adding these fields to `src` at the top, and copying of PURLs from `src` should happen unconditionally. This would allow author to provide more precise PURLs through `src` field. Currently this affects `github-linguist` package, for example:

```
nix-repl> github-linguist.src.meta.identifiers.purl
"pkg:github/github-linguist/linguist@v9.1.0"

nix-repl> github-linguist.meta.identifiers.purl
"pkg:gem/github-linguist@9.1.0?platform=ruby"
```

it provides own `src` using `fetchFromGitHub`, but the `type` is still `gem`.
