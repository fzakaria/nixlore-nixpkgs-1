From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cliphist
Date: Tue, 15 Oct 2024 18:57:18 +0000
Message-ID: <348819.c2414782628@nixpkgs.nixlore.dev>
In-Reply-To: <348819@nixpkgs.nixlore.dev>
References: <348819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348819#issuecomment-2414782628
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get it working with this overlay (which updates it to the latest commit).
```nix
final: prev: {
  cliphist = prev.cliphist.overrideAttrs (_old: {
    src = final.fetchFromGitHub {
      owner = "sentriz";
      repo = "cliphist";
      rev = "c49dcd26168f704324d90d23b9381f39c30572bd";
      sha256 = "sha256-2mn55DeF8Yxq5jwQAjAcvZAwAg+pZ4BkEitP6S2N0HY=";
    };
    vendorHash = "sha256-M5n7/QWQ5POWE4hSCMa0+GOVhEDCOILYqkSYIGoy/l0=";
  });
}
```
