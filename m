From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeplane fails on startup
Date: Wed, 09 Oct 2024 11:24:16 +0000
Message-ID: <346419.c2402049339@nixpkgs.nixlore.dev>
In-Reply-To: <346419@nixpkgs.nixlore.dev>
References: <346419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346419#issuecomment-2402049339
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is nondeterminism-related. For some reason the `share/freeplane/core/org.freeplane.core/META-INF/MANIFEST.MF` file is missing in the binary cache. When I build it myself without using the binary cache, it works fine. You may "fix" it for yourself by calling `overrideAttrs` on the `freeplane` and changing any environment variables, like this:

```nix
freeplane.overrideAttrs (old: {
  preferLocalBuild = true;
  allowSubstitutes = false;
})
```

Edit: #347517 should fix it
