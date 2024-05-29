From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: 2023 -> 2024
Date: Wed, 29 May 2024 07:36:42 +0000
Message-ID: <314295.c2136738297@nixpkgs.nixlore.dev>
In-Reply-To: <314295@nixpkgs.nixlore.dev>
References: <314295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314295#issuecomment-2136738297
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mistery deepens: the builds proceeds when building this variant of `polyml` (which currently uses the same version Isabelle expects) but some tests fail
```nix
pkgs.polyml.overrideAttrs {
  configureFlags = [ "--enable-intinf-as-int" "--with-gmp" "--disable-shared" ];
  buildFlags = [ "compiler" ];
}
```

~~Now testing without~~ Leaving `buildFlags` as-is does not help, checking whether it's related to `configureFlags`

PS: Turns out, the tests just fail if I force a rebuild of `polyml` (by changing `pname`) so we might need to fix polyml first  :sweat:
