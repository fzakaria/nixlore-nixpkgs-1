From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: Add needed rocm libraries to rocmPath
Date: Sat, 06 Apr 2024 22:46:51 +0000
Message-ID: <297447.c2041224141@nixpkgs.nixlore.dev>
In-Reply-To: <297447@nixpkgs.nixlore.dev>
References: <297447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297447#issuecomment-2041224141
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might this be because `nix-shell` doesn't have access to the `nixpkgs.config.rocmSupport = true;` config that I have in my `configuration.nix`?

@dchambers yes, it compiled without gpu support. I never added support for reading `rocmSupport` because I was unable to get it to do anything. I now see that I should have set `nixpkgs.config.rocmSupport = true;` to test it.

Is there anything stopping you from using the current version of ollama (0.1.30) that's in nixpkgs-unstable? As far as I know, rocm is working correctly now. If 0.1.30 compiled with `acceleration = "rocm";` set doesn't use your gpu, please open an issue with details and ping me.
