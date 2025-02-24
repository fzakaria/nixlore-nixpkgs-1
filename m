From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seabios: make reproducible
Date: Mon, 24 Feb 2025 15:41:16 +0000
Message-ID: <384792.r2637589337@nixpkgs.nixlore.dev>
In-Reply-To: <384792@nixpkgs.nixlore.dev>
References: <384792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384792#pullrequestreview-2637589337
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could also create .version file in postPatch making this still reproducible if there ever is a release without a tarball beinge avaivble.

```nix
  postPatch = ''
    echo ${finalAttrs.version} > .version
  '';
```
