From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fprintd-1.94.2
Date: Sat, 23 Mar 2024 15:32:50 +0000
Message-ID: <298150.c2016526150@nixpkgs.nixlore.dev>
In-Reply-To: <298150@nixpkgs.nixlore.dev>
References: <298150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298150#issuecomment-2016526150
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/298211 merged, there is no longer a need for using an overlay to apply the workaroud, you may just set
```nix
services.fprintd.package = pkgs.fprintd.overrideAttrs {
  mesonCheckFlags = [
    "--no-suite"
    "fprintd:TestPamFprintd"
  ];
};
```
