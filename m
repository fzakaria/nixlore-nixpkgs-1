From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix propagatedUserEnvPkgs when __structuredAttrs is true again
Date: Tue, 25 Mar 2025 17:40:37 +0000
Message-ID: <392928.c2752054697@nixpkgs.nixlore.dev>
In-Reply-To: <392928@nixpkgs.nixlore.dev>
References: <392928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392928#issuecomment-2752054697
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What attribute do you want tested?

I would like to see if

```nix
pkgs.hello.overrideAttrs { __structuredAttrs = true; propagatedUserEnvPkgs = [ null pkgs.bash ]; }
```

built output produces the correct `$out/nix-support/propagated-user-env-packages` file.

I would be curious about the result for `[ null null pkgs.bash ]` and `[ null null ]` as well.

> I'll spin up a build on my Ampere system at home.

Thanks a lot!
