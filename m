From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Mon, 30 Oct 2023 13:14:35 +0000
Message-ID: <262152.c1785170873@nixpkgs.nixlore.dev>
In-Reply-To: <262152@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#issuecomment-1785170873
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now ready for review. Any insight welcome.

I did test it with 

```
nix-build -E'(import ./. { system = "'{{x86_64,aarch64}-darwin,x86_64-linux}'"; })'.bazel_{4,5,6,7}.tests
```

And while bazel_6 fails to build on darwin, I consider this pretty unrelated, as it fails to find codesign, so probably a sandbox / patching issue.

Tests do pass on linux for all bazel versions, and on darwin for bazel_7.
