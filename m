From: "dwilliam62" <dwilliam62@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cliphist
Date: Wed, 16 Oct 2024 16:42:00 +0000
Message-ID: <348819.c2417371192@nixpkgs.nixlore.dev>
In-Reply-To: <348819@nixpkgs.nixlore.dev>
References: <348819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348819#issuecomment-2417371192
X-GitHub-Login: dwilliam62
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an override that worked for me until the fix gets to unstable branch    

```environment.systemPackags = [
  (cliphist.overrideAttrs (_old: {
    src = pkgs.fetchFromGitHub {
      owner = "sentriz";
      repo = "cliphist";
      rev = "c49dcd26168f704324d90d23b9381f39c30572bd";
      sha256 = "sha256-2mn55DeF8Yxq5jwQAjAcvZAwAg+pZ4BkEitP6S2N0HY=";
    };
    vendorHash = "sha256-M5n7/QWQ5POWE4hSCMa0+GOVhEDCOILYqkSYIGoy/l0=";
  }))
];
```
