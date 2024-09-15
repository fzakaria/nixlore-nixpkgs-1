From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qpdfview
Date: Sun, 15 Sep 2024 15:17:05 +0000
Message-ID: <342087.c2351634478@nixpkgs.nixlore.dev>
In-Reply-To: <342087@nixpkgs.nixlore.dev>
References: <342087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342087#issuecomment-2351634478
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the following pattern in `preConfigure` is the problem:

```
    qmakeFlags+=(*.pro)
```

Should be possible to fix this by turning structuredAttrs on. Will test and see whether there are others.
