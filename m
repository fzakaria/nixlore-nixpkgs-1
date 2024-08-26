From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: novops gets built twice
Date: Mon, 26 Aug 2024 19:04:45 +0000
Message-ID: <337466.c2310878028@nixpkgs.nixlore.dev>
In-Reply-To: <337466@nixpkgs.nixlore.dev>
References: <337466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337466#issuecomment-2310878028
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you look at the build log I used, `Compiling aws-sdk-sso v1.23.0` appears twice, one before and one after starting the test phase.

> [PierreBeucher/novops@`d13a371`/Cargo.toml#L64-L66](https://github.com/PierreBeucher/novops/blob/d13a3717c22365b925f6fbc59696d6300ef040ad/Cargo.toml#L64-L66)
> If package had non-default `checkType` or `checkFeatures` that affected all crates, then it could be full second recompile.

I think you are looking in the good direction: I think the `profile.test` 
https://github.com/PierreBeucher/novops/blob/d13a3717c22365b925f6fbc59696d6300ef040ad/Cargo.toml#L68
is what triggers the rebuild. I haven't tested removing this from the file but my guess is that it would fix the issue. Is there a way to ignore the `profile.test`from nixpkgs ? or a way that maybe upstream can keep a specific on-demand debug profile ?
