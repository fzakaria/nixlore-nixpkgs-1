From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg-full
Date: Mon, 24 Mar 2025 18:27:51 +0000
Message-ID: <392771.c2749054039@nixpkgs.nixlore.dev>
In-Reply-To: <392771@nixpkgs.nixlore.dev>
References: <392771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392771#issuecomment-2749054039
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I don't understand is why the `version` being passed to `makePkgconfigItem` isn't working. But, I can patch it out like so:
```
  preInstall = ''
    sed -i 's@^Version.*@Version: ${finalAttrs.version}@g' ./generated/*.pc
  '';
```

I also tried specifying `version` instead of inheriting it, but it still fails with an empty version string.
```diff
-inherit (finalAttrs) version;
+version = finalAttrs.version;
```
