From: "avrahamappel" <avrahamappel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: phpExtensions.opentelemetry 1.0.2 on MacOS Sonoma
Date: Thu, 18 Apr 2024 03:49:45 +0000
Message-ID: <304809.c2062939749@nixpkgs.nixlore.dev>
In-Reply-To: <304809@nixpkgs.nixlore.dev>
References: <304809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304809#issuecomment-2062939749
X-GitHub-Login: avrahamappel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I can get it to compile by disabling the `parentheses-equality` check:

```nix
opentelemetry.overrideAttrs (attrs: {
  NIX_CFLAGS_COMPILE = (attrs.NIX_CFLAGS_COMPILE or "") + " -Wno-parentheses-equality";
})
```

I assume that at some point the upstream package may fix the code that causes the error. What should nixpkgs do in the meantime? Add the workaround? Mark it as broken?
