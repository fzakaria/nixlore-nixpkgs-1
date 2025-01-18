From: "Mansindam" <Mansindam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libSDL3
Date: Sat, 18 Jan 2025 20:28:29 +0000
Message-ID: <324694.c2599866321@nixpkgs.nixlore.dev>
In-Reply-To: <324694@nixpkgs.nixlore.dev>
References: <324694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324694#issuecomment-2599866321
X-GitHub-Login: Mansindam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright well I was forced to learn how this miserable ecosystem operates:

The PR is insufficient for running the new GPU api (kind of the main point of sdl3), you need to add `[ vulkan-headers vulkan-loader]` to the dlopenPropagatedBuildInputs if you want SDL_CreateGPUDevice to have a chance

Apps may also want to support dxil/msl etc.. but spirv at least is vital

For anyone else who wants it now, best I came up with is to clone and patch nixpkgs then link that as a flake input:
inputs.nixpkgs.url = "path:/pathtolocalnixpkgs"
