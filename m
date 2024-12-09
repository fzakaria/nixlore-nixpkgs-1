From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bug(wyoming-faster-whisper): ValueError: This CTranslate2 package was not compiled with CUDA support
Date: Mon, 09 Dec 2024 17:13:37 +0000
Message-ID: <363601.c2528784231@nixpkgs.nixlore.dev>
In-Reply-To: <363601@nixpkgs.nixlore.dev>
References: <363601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363601#issuecomment-2528784231
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ValueError: This CTranslate2 package was not compiled with CUDA support

Sorry, I completely misread the error message. The wyoming-faster-whisper module only configures faster-whisper and expects that you enable `nixpkgs.config.cudaSupport` in your config.

Make sure to set up the nix-community cache to get the unfree cuda packages not available on cache.nixos.org though.

https://discourse.nixos.org/t/cuda-cache-for-nix-community/56038
