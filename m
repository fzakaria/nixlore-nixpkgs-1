From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: remove discouraged use of finalAttrs.pname
Date: Mon, 02 Jun 2025 21:19:47 +0000
Message-ID: <413307.c2932534146@nixpkgs.nixlore.dev>
In-Reply-To: <413307@nixpkgs.nixlore.dev>
References: <413307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413307#issuecomment-2932534146
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilds because pname is defined as:

```
  pname =
    "cmake"
    + lib.optionalString isMinimalBuild "-minimal"
    + lib.optionalString cursesUI "-cursesUI"
    + lib.optionalString qt5UI "-qt5UI";
```

It seems to me, that using `finalAttrs.pname` for the docs directory could actually be intended.
