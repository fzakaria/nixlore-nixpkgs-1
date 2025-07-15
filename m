From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piper1-gpl: init at 1.3.0
Date: Tue, 15 Jul 2025 18:28:03 +0000
Message-ID: <425484.c3074925166@nixpkgs.nixlore.dev>
In-Reply-To: <425484@nixpkgs.nixlore.dev>
References: <425484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425484#issuecomment-3074925166
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 preBuild = ''
    cd /build/source
    mkdir -p /build/source/_skbuild/linux-x86_64-3.13/cmake-build/espeak_ng/src
    cp -r ${espeak-ng-src} /build/source/_skbuild/linux-x86_64-3.13/cmake-build/espeak_ng/src/espeak_ng_external
  '';
```

The issue is that this is very hardcoded, this package should just support all the platforms that espeak supports but it doesn't due to needing a currently unstable source of espeak that unfortunately isn't trivially overridable with the derivation we have in nixpkgs.

Additionally, this can go in the `postConfigure` phase rather than `preBuild`

I think we'll just need to create a full espeak-ng unstable derivation and not just the src fetcher output.
