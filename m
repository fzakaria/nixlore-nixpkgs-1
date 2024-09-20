From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sunshine: Missing amd and intel gpu encoding deps
Date: Fri, 20 Sep 2024 06:47:26 +0000
Message-ID: <343169.c2362954045@nixpkgs.nixlore.dev>
In-Reply-To: <343169@nixpkgs.nixlore.dev>
References: <343169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343169#issuecomment-2362954045
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sunshine seems to use CUDA exclusively for [NVFBC capture](https://github.com/LizardByte/Sunshine/blob/master/docs/getting_started.md). For regular GPU accelerated video encoding, the standard VAAPI driver should be sufficient for both AMD and Intel which are the drivers that the Archlinux docs mention  (not ROCM).

For the VAAPI drivers, Nix uses the module system to enable these. See this page on enabling the [necessary drivers](https://nixos.wiki/wiki/Accelerated_Video_Playback).
