From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Fri, 15 Aug 2025 07:13:03 +0000
Message-ID: <413255.c3190817910@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-3190817910
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fex uses jemalloc which doesn't like my desktop's 64k page size...

~~Does nixpkgs-review override `doCheck`? The FEX derivation explicitly disables it after all...~~

The FEX derivation has a note about non-4k systems, and this is already an issue in the existing FEX derivation:
```nix
  # Unsupported on non-4K page size kernels (e.g. Apple Silicon)
  doCheck = true;
```

I'm not very familiar with nixpkgs-review, but perhaps you can post the thoughts you had without the tool since your system does not support running the tests?
