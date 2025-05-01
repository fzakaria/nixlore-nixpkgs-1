From: "askaramirov" <askaramirov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnvBubblewrap: Fix ignoring
Date: Thu, 01 May 2025 06:58:34 +0000
Message-ID: <337591.c2844221878@nixpkgs.nixlore.dev>
In-Reply-To: <337591@nixpkgs.nixlore.dev>
References: <337591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337591#issuecomment-2844221878
X-GitHub-Login: askaramirov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

temporary fix that im using now, this overlay:

```nix
(final: prev: {
  buildFHSEnvBubblewrap = (args@{ extraBwrapArgs ? [ ], ... }:
    prev.buildFHSEnvBubblewrap (args // {
      extraBwrapArgs = extraBwrapArgs ++ [ "--bind /s /s --bind /r /r --bind /w /w --bind /v /v " ];
    }));
})
```
