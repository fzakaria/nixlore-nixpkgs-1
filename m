From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kakoune-lsp: 16.0.0 -> 17.1.1
Date: Wed, 01 May 2024 21:37:03 +0000
Message-ID: <302761.c2089177499@nixpkgs.nixlore.dev>
In-Reply-To: <302761@nixpkgs.nixlore.dev>
References: <302761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302761#issuecomment-2089177499
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To anyone who wants to use inlay diagnostics with the current stable version of Kakoune, add the following to the `patches` of `kakoune-unwrapped`:

```
# "Support -after switch for flag-lines highlighter"
# Needed by kakoune-lsp v16.0.0+ for inlay diagnostics.
(fetchpatch2 {
  url = "https://github.com/mawww/kakoune/commit/c124c8f517c921bee2017cdf5081f3e8b98e27b9.patch";
  hash = "sha256-R+B29aKb9WGgEmNmVN0ZL0wPWrBFcTYglVBfhCjKENQ=";
  includes = [ "src/highlighters.cc" ];
})
```

I've been using this for a while with no issues.
