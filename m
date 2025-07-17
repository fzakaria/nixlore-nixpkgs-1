From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] intel-oneapi.{base,hpc}kit: init at 2025.2.0.592, 2025.2.0.575
Date: Thu, 17 Jul 2025 13:26:27 +0000
Message-ID: <424900.c3084070320@nixpkgs.nixlore.dev>
In-Reply-To: <424900@nixpkgs.nixlore.dev>
References: <424900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424900#issuecomment-3084070320
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some experimenting, I got the compiler working properly. It'll probably need some wrapping to work smoothly, similar to clangs packaging.

For testing: to get basic C++ compilation to work, you seemingly need the same flags as for clang, i.e.:

```
cat $(nix build --print-out-paths nixpkgs#clang)/nix-support/*flags
# For example:
# cat /nix/store/3awwcrqv9lpcq553zs2zb7y0mr5niswd-clang-wrapper-19.1.7/nix-support/*flags
```

and just run `icpx` with those flags.
