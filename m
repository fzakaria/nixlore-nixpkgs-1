From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchtor: init
Date: Fri, 18 Jul 2025 04:29:23 +0000
Message-ID: <414912.c3086681925@nixpkgs.nixlore.dev>
In-Reply-To: <414912@nixpkgs.nixlore.dev>
References: <414912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414912#issuecomment-3086681925
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's an interesting idea. How would you implement the `noTor` feature for a setup hook? Fetchers don't easily support adding arbitrary environment variables.

Most values I can think of that fit into `noTor` are static, so I imagine an override with a default value of `[ ]`.

Here's a normal use, following your example earlier:

```
fetchpatch {
  nativeBuildInputs = [ tor.proxyHook ];
  url = "http://eweiibe6tdjsdprb4px6rqrzzcsi22m4koia44kc5pcjr7nec2rlxyad.onion/tpo/core/tor/-/commit/b2790caacc105a99439da717de2b78f18f297d78.patch";
  hash = "sha256-oPDlt1njSk3bCo36c1lzlY0kGRQsB/GUc2S6o3f3ZDU=";
}
```

And here's a mixed usage, where (say) a GitHub repository contains a submodule with an onion address:

```
fetchFromGitHub {
  owner = "slinkycat";
  repo = "trickz";
  rev = "cafebabe";
  hash = "sha256-DGD73i+ZHFgtCo+pMj5JaMovvb5vS1x20hmc5t29//o=";
  fetchSubmodules = true;
  
  // Get the real stuff on the onion network, but not the GitHub repositories.
  nativeBuildInputs = [
    (tor.proxyHook.override { noTor = [ ".github.com" ]; })
  ];
}
```
