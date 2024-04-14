From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: CUDA fixes
Date: Sun, 14 Apr 2024 21:53:45 +0000
Message-ID: <304069.rc1564943999@nixpkgs.nixlore.dev>
In-Reply-To: <304069.rc1564935698@nixpkgs.nixlore.dev>
References: <304069@nixpkgs.nixlore.dev> <304069.rc1564935698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304069#discussion_r1564943999
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix

But what if the user wants to use multiple cores for the rest of the build? From my testing, nvcc_threads only had effect during parts of the build that were building CUDA objects and not the rest of the C++ compilation. Tying it together severely limits the number of cores you can use unless you have tons of RAM, resulting in net slower builds than using all cores for C++ and 1 for CUDA.
