From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: no easy/convenient way to build from a fork or untagged commit
Date: Sat, 14 Jun 2025 16:55:34 +0000
Message-ID: <415969.c2972871065@nixpkgs.nixlore.dev>
In-Reply-To: <415969@nixpkgs.nixlore.dev>
References: <415969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415969#issuecomment-2972871065
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I looked so much at the `builder.nix` and still missed it. 😅

I would guess that depending on what exactly was changed, one must also override the source of the final derivation, as it also seems to build something^^
Like this I guess:
```nix
{fetchgit, k3s}:
let
  k3sRepo = fetchgit {
    url = "https://github.com/k3s-io/k3s";
    rev = "d4dd0ee910b05af0a83de78b4acb52071917f8bb";
    hash = "sha256-9ZourJDdodGTSxdrEiKPHZBSMUimgNTLz7swtL/7yxk=";
  };
  vendorHash = "sha256-ojzoxqtVYSmw5gZk+0W4V5ImRcXX451QauIFNR9j9eY=";
in
(k3s.override {
  overrideBundleAttrs = {
    src = k3sRepo;
    inherit vendorHash;
  };
}).overrideAttrs (prevAttrs: {
  src = k3sRepo;
  inherit vendorHash;
})
```

If you agree then I'll open a small PR to document this 🙂
