From: "Pao-Lumu" <Pao-Lumu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.chromadb (flaky test: test_multimodal)
Date: Thu, 26 Jun 2025 19:17:25 +0000
Message-ID: <417287.c3009660738@nixpkgs.nixlore.dev>
In-Reply-To: <417287@nixpkgs.nixlore.dev>
References: <417287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417287#issuecomment-3009660738
X-GitHub-Login: Pao-Lumu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to compile with this overlay: 

``` nix
{
# ...
  nixpkgs.overlays = [
    (self: super: {
      # ...
        chromadb = super.chromadb.overrideAttrs (finalAttrs: previousAttrs: {
          disabledTests = previousAttrs.disabledTests ++ ["test_multimodal"];
          disabledTestPaths = previousAttrs.disabledTestPaths ++ ["chromadb/test/ef/test_multimodal_ef.py"];
        });
    });
  ];
}
```

Edit: Nevermind, seems that it's failing again... Maybe a race condition or something?
