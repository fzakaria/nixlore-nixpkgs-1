From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 27 Dec 2024 14:56:43 +0000
Message-ID: <365057.c2563776324@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2563776324
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, if we split it up – which I agree is a good idea – then what remaining meaning does `toolchain` have?

Toolchain is covering more than just the cc, linker, and bintools. It's guarding previous checks for `useLLVM` as `toolchain == "llvm"`. So it doesn't just specify what options are in use but as a simple definition for what toolchain we have in use.

> * It implies `linker`, `cc`, `bintools`, but other code still will have to check `toolchain`. This is problematic and will invite expressions to check the incorrect value because in normally cases they are associated with each other.

I can update the predicates to add fixed attributes which change based on the new attributes. Then it'll be easier to check. But I think having better documentation on what `toolchain` could be would also suffice. If people were to use a wrong value, it'd be immediately clear since there wouldn't be a change in behavior.

> * but then I'd at least enforce that the behavior matches the prescription, i.e. if we have conflicting `bintools` and `linker`, I'd fail for now.

I'm not sure I follow with the behavior. Some of the new behavior is in place but to get any further would require significant work and likely would have to go to staging. My thinking was to leave that change for later, especially since a lot of packages and stuff will require tuning.
