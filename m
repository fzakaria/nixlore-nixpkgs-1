From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: patch the path to llvm-strip instead of using `/usr/bin/strip` on darwin
Date: Fri, 06 Dec 2024 14:03:04 +0000
Message-ID: <362388.r2484921346@nixpkgs.nixlore.dev>
In-Reply-To: <362388@nixpkgs.nixlore.dev>
References: <362388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362388#pullrequestreview-2484921346
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. on `staging-next` built rustc & cargo outside sandbox on aarch64-darwin and then built `ruff` in `sandbox = relaxed;` and built fine.

```
$ nix-store --query -R /nix/store/swy0zgm75f6385njibppbplsxqb8x9f6-rustc-1.83.0
/nix/store/1w5wdysl1sqnwxaa6j4j4llss93jfn5z-libiconv-107
/nix/store/1k3h865wpr3fzi1mp0j8lndnmmcdr4wr-libxml2-2.13.4
/nix/store/icai2b2bh2rrlhlhnasansdr0p1p7am6-zlib-1.3.1
/nix/store/s17z21xw3p164z0nlgd4v7h4jlr30sjq-libffi-3.4.6
/nix/store/x6xs2b06am37bx45xr59qi14bbws8s34-libcxx-19.1.4
/nix/store/7b9pbhkcqsww1miks3zql7qnqid38qa7-llvm-19.1.4-lib
/nix/store/ggbsv8vxj759k624wi6xvw1yfhi8j59k-bash-5.2p37
/nix/store/px76sq9i5mx39g17bsaj379yhqhdz9w7-llvm-19.1.4
/nix/store/swy0zgm75f6385njibppbplsxqb8x9f6-rustc-1.83.0
```

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
