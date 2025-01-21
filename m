From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-expand (aarch64-darwin)
Date: Tue, 21 Jan 2025 21:47:49 +0000
Message-ID: <374458.c2605807331@nixpkgs.nixlore.dev>
In-Reply-To: <374458@nixpkgs.nixlore.dev>
References: <374458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374458#issuecomment-2605807331
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No luck with this in my overlays, same error. Am I doing it wrong?

```
bat = prev.bat.overrideAttrs (prevAttrs: {
  patches = prevAttrs.patches ++ [
    (prev.fetchpatch {
      name = "cargo-vendor-empty-dirs.patch";
      url = "https://github.com/sharkdp/bat/commit/498df11a509051f23155039142b0d74c18e31b60.patch";
      hash = "sha256-8bWbBz0bcSevVtVzsCeP8HwehxkswLd1WJ9T0HIdeIY=";
    })
  ];
});
```
