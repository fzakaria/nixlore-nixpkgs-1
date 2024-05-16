From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Thu, 16 May 2024 21:04:18 +0000
Message-ID: <310343.rc1604038053@nixpkgs.nixlore.dev>
In-Reply-To: <310343.rc1604011494@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.rc1604011494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1604038053
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build-extension.nix b/pkgs/tools/security/ghidra/build-extension.nix
> @@ -0,0 +1,78 @@
> +{ lib
> +, stdenv
> +, unzip
> +, jdk
> +, gradle
> +, ghidra

I really like the idea to expose it through `ghidra` because i think that makes this feature much more discoverable, but maybe it's easier to just expose it as a completely differentPackage, that takes `ghidra` as an argument.
Am I correct in the assumption, that this would greatly simplify everything?

Is there a way to just re-callPackage this in the `passthru` and have it be picked up everywhere afterwards automatically or would we also need to pass these modified `buildGhidraExtension` and `buildGhidraScripts`  explicitly throughout the entire callchain?
