From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove CUDA 11?
Date: Sun, 03 Aug 2025 23:35:28 +0000
Message-ID: <396522.c3148776741@nixpkgs.nixlore.dev>
In-Reply-To: <396522@nixpkgs.nixlore.dev>
References: <396522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396522#issuecomment-3148776741
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that in isolation GCC should act pretty much like "any other package" and that much of the complexity is in the initial bootstrap that wouldn't be relevant for you. But of course the main things you lose are the things that incur the maintenance burden of old compilers to begin with - adapting changes intended for newer versions to them, keeping the compilers themselves building with newer toolchains, mai tai ING support for packages using them including older versions of dependencies where required, and so on. The more standalone your use case is the more likely it is to be practical, especially if you only need to support one platform, one configuration, etc.; I'm not familiar enough with CUDA internals to say what the likely challenges would be.
