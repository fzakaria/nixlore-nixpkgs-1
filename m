From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: whisper-cpp: segfault on initializing (any?) backend due to no backends being present
Date: Thu, 17 Jul 2025 22:49:39 +0000
Message-ID: <409684.c3085740031@nixpkgs.nixlore.dev>
In-Reply-To: <409684@nixpkgs.nixlore.dev>
References: <409684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409684#issuecomment-3085740031
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works in the latest release.  I used this override:
```
let
  whisperUpdated = pkgs.whisper-cpp.overrideAttrs (oldAttrs: {
    src = pkgs.fetchFromGitHub {
      owner = "ggml-org";
      repo = "whisper.cpp";
      rev = "a8d002cfd879315632a579e73f0148d06959de36";
      sha256 = "sha256-dppBhiCS4C3ELw/Ckx5W0KOMUvOHUiisdZvkS7gkxj4=";
    };
  });
in
```
