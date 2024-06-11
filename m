From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Tue, 11 Jun 2024 07:42:51 +0000
Message-ID: <315409.c2160019596@nixpkgs.nixlore.dev>
In-Reply-To: <315409@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#issuecomment-2160019596
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be possible to do something like this:

```nix
let
  env = if stdenv.hostPlatform.isAarch64 then clangStdenv else stdenv;
in
env.mkDerivation {
  ...
```

Not sure how it behaves when cross-compiling, though
