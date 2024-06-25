From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jaxlib: fix bazel hash
Date: Tue, 25 Jun 2024 19:14:25 +0000
Message-ID: <321559.c2189787888@nixpkgs.nixlore.dev>
In-Reply-To: <321559@nixpkgs.nixlore.dev>
References: <321559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321559#issuecomment-2189787888
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, I added this custom overlay:

```nix
(self: super: {
  openblas = super.openblas.overrideAttrs (oldAttrs: {
    makeFlags = oldAttrs.makeFlags ++ [
      "DEBUG=1"
    ];
  });
})
```

To try to debug a segfault with Openblas, do you think it might be the cause?

Note2: I have no clue how to verify if that custom overlay could have an impact.
