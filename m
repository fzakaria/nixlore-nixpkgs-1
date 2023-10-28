From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.jedi-language-server
Date: Sat, 28 Oct 2023 19:02:29 +0000
Message-ID: <263493.c1783898766@nixpkgs.nixlore.dev>
In-Reply-To: <263493@nixpkgs.nixlore.dev>
References: <263493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263493#issuecomment-1783898766
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the one I used: 
```nix
nixpkgs-master.url = "github:NixOS/nixpkgs/master";
# ...
pkgs-master = nixpkgs-master.legacyPackages.${system};
# ...
(self: super: {
  python311 = super.python311.override {
    packageOverrides = pyself: pysuper: {
      # https://github.com/NixOS/nixpkgs/pull/262733
      inherit (pkgs-master.python311Packages) pygls cmake-language-server jedi-language-server ruff-lsp;
    };
  };
  python311Packages = self.python311.pkgs;
})
```
