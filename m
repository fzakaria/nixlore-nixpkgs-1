From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hook.sh: split out `cmakeDefaultFlags`
Date: Wed, 21 Aug 2024 20:55:37 +0000
Message-ID: <335682.c2302997817@nixpkgs.nixlore.dev>
In-Reply-To: <335682@nixpkgs.nixlore.dev>
References: <335682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335682#issuecomment-2302997817
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The last commit says:
> 
> > This enables developers to get the default CMake flags provided by Nixpkgs without having to use cmakeConfigurePhase.
> 
> I don't understand the reason for that last commit, yet. Why is that important, what would you do with those flags?

In a build flow where other build tools control CMake, the package developer needs to configure the command-line arguments for CMake without executing CMake itself. A Bash function to provide the flags without running the whole `cmakeConfigurePhase` might be helpful in such circumstances.

Update: Such use cases are essentially edge cases. I shouldn't emphasize them too much.
