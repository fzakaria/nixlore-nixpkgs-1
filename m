From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotube: add aarch64 support
Date: Fri, 27 Sep 2024 11:20:43 +0000
Message-ID: <344837.r2333474592@nixpkgs.nixlore.dev>
In-Reply-To: <344837@nixpkgs.nixlore.dev>
References: <344837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344837#pullrequestreview-2333474592
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO it should be something like this, since it's easier to understand:
```nix
src =
  if stdenv.isAarch64 then
    fetchArtifact {
      filename = "Spotube-linux-aarch64.deb";
      hash = "sha256-s7wrt/7whAvaF0m15bxqhd6g8I7E+tRYLJYrHpTaiwc=";
    }
  else
    fetchArtifact {
      filename = "Spotube-linux-x86_64.deb";
      hash = "sha256-R/yHXx29T/7NNc1L1AmevzXp1k98qnmvOEd3cfSlJuA=";
    };
```
