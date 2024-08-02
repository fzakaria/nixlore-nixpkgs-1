From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waveterm: init v0.7.6
Date: Fri, 02 Aug 2024 20:17:11 +0000
Message-ID: <330918.c2266085300@nixpkgs.nixlore.dev>
In-Reply-To: <330918@nixpkgs.nixlore.dev>
References: <330918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330918#issuecomment-2266085300
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we just do `if stdenvNoCC.isDarwin then info.darwin.version else info.linux.version` for `meta`? So it becomes

```nix
meta = {
  changelog = "https://github.com/wavetermdev/waveterm/releases/tag/v${
    if stdenvNoCC.isDarwin then info.darwin.version else info.linux.version
  }";
  description = "An Open-Source, AI-Native, Terminal Built for Seamless Workflows";
  homepage = "https://github.com/wavetermdev/wavetermn";
  license = lib.licenses.asl20;
  mainProgram = pname;
  platforms = lib.platforms.unix;
};
```
