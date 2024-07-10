From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: generating completion/manual by running compiled program breaks cross compilation
Date: Wed, 10 Jul 2024 10:52:55 +0000
Message-ID: <308283.c2220190388@nixpkgs.nixlore.dev>
In-Reply-To: <308283@nixpkgs.nixlore.dev>
References: <308283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2220190388
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I can only think of ptrace hacks (or patching bash, if we only want to catch this being done from nix build scripts. Or VMs.), not ideal.

Someone once mentioned that additional elf flag bits can be used to prevent the execution of packages prepared for `hostPlatform`, even in native compilation. Maybe you could search for the discussions about `strictDeps`.

----

I just briefly imagined that, for example, we modify `ld`, or even the kernel mechanism, so that a binary file with a "Nix flag bit" on 1 is allowed to execute, but the default 0 is not allowed. Then we don't add this bit to the elf file until the last step of building the package, so all binary files produced during the process cannot be executed.
