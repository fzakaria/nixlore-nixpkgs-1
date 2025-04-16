From: "tsssni" <tsssni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvdb (template error on darwin)
Date: Wed, 16 Apr 2025 00:58:03 +0000
Message-ID: <399029.c2807897630@nixpkgs.nixlore.dev>
In-Reply-To: <399029@nixpkgs.nixlore.dev>
References: <399029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399029#issuecomment-2807897630
X-GitHub-Login: tsssni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AcademySoftwareFoundation/openvdb/pull/1977 fix this, bump to version v12.0.1 works and I have tested it locally

```nix
openvdb.overrideAttrs (old: rec {
    version = "12.0.1";
    src = fetchFromGitHub {
    owner = "AcademySoftwareFoundation";
    repo = "openvdb";
    rev = "v${version}";
    sha256 = "sha256-ofVhwULBDzjA+bfhkW12tgTMnFB/Mku2P2jDm74rutY=";
  };
})
```
