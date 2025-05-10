From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celluloid: 0.27 -> 0.28
Date: Sat, 10 May 2025 17:37:10 +0000
Message-ID: <396308.c2869045562@nixpkgs.nixlore.dev>
In-Reply-To: <396308@nixpkgs.nixlore.dev>
References: <396308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396308#issuecomment-2869045562
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having some issues, such as black screen flickering and my options were not being saved thus I checked the changelog of celluloid to see if it was an issue witht he update, and turns out yes, the changelog suggests applying 3 patches.  The first 2 to fix flickering on nvidia, and the last one to fix the issue with the config file not being saved.

I applied this overlay, which gets the patches from the release changelog and it fixed everything as announced, not sure if the first 2 would break anything for non-nvidia users if applied, but I think at least the third one may be worth applying.

```
  celluloid = prev.celluloid.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [
      (builtins.fetchurl {
        url = "https://github.com/celluloid-player/celluloid/commit/b9004ea88629e61fec19e40c74ebd137d75ebcf8.patch";
        sha256 = "1np330y9i5hwmm472d5bcw06xz7c2xy6amdakh4fa2kkhqh68377";
      })
      (builtins.fetchurl {
        url = "https://github.com/celluloid-player/celluloid/commit/85d6c6cc478bac4bdd0b32757c31549171efb8b4.patch";
        sha256 = "09r0avh60zx9nd1zxmw8538ir3617vgigk0hxzgqv8rld1ipiq2q";
      })
      (builtins.fetchurl {
        url = "https://github.com/celluloid-player/celluloid/commit/9267da8c907834d74f92970b66dea2ce30904408.patch";
        sha256 = "0syxz21y93s5s33i85k57nalf9ch1ynw3k8ifbzfii8aijpqflf9";
      })
    ];
  });
```
