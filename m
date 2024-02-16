From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 16 Feb 2024 02:36:17 +0000
Message-ID: <289108.c1947668517@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1947668517
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viraptor are you aware of how ollama patches llama-cpp with `include (../../../ext_server/CMakeLists.txt)`, which splices ollama's files (from outside llama-cpp's directory) into llama-ccp's build process? This would have to be accounted for, and the path to this file in the nix store may have to be patched in. Maybe it would be best to add an input to the llama-cpp module that appends custom patches before building the server and libraries?
