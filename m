From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq: crashes on launch on aarch64-darwin
Date: Thu, 08 May 2025 12:37:24 +0000
Message-ID: <404821.c2862907375@nixpkgs.nixlore.dev>
In-Reply-To: <404821@nixpkgs.nixlore.dev>
References: <404821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404821#issuecomment-2862907375
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm it works after signing on my `aarch64-darwin`:

```nix
(pkgs.logseq.overrideAttrs (
  finalAttrs: prevAttrs: {
    nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [
      pkgs.darwin.autoSignDarwinBinariesHook
    ];
  }
))
```
