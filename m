From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: openai-whisper-cpp with VULKAN support
Date: Sat, 19 Oct 2024 01:24:20 +0000
Message-ID: <349669.c2423427151@nixpkgs.nixlore.dev>
In-Reply-To: <349669@nixpkgs.nixlore.dev>
References: <349669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349669#issuecomment-2423427151
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, im not a maintainer for it

You can add it by adding `GGML_VULKAN` like cuda is added https://github.com/NixOS/nixpkgs/blob/30cae82b985d4c387c34c7087beef526bbc44313/pkgs/tools/audio/openai-whisper-cpp/default.nix#L78

And adding 
`, vulkanSupport ? true` to args
Or `? stdenv.hostPlatform.isLinux` if its linux only
 
And then `shaderc` in `nativeBuildInputs` behind `vulkanSupport` conditional
