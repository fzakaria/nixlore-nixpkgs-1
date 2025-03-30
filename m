From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fix krisp module
Date: Sun, 30 Mar 2025 11:35:39 +0000
Message-ID: <290077.c2764515891@nixpkgs.nixlore.dev>
In-Reply-To: <290077@nixpkgs.nixlore.dev>
References: <290077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290077#issuecomment-2764515891
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could those be automatically re-calculated on each new release, or would they need to be manually sourced?

They don't change much (I haven't needed to update the script since October last year), but when they do it will typically need human intervention.

> How exactly are they derived? I saw the comment but I'm not sure what we're running `objdump` on.

They can change for two reasons:

- the mangling changed (see https://demangler.com/ for an explanation; for example, `_ZN7discord4util17IsSignedByDiscordERKNSt2Cr12basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEE` is a mangled version of `discord::util::IsSignedByDiscord(std::Cr::basic_string<char, std::Cr::char_traits<char>, std::Cr::allocator<char> > const&)`)
- the structure of the program changed

The former is usually relatively easy to fix: run `objdump -t | grep KrispInitialize` or `objdump -t | grep IsSignedByDiscord` on the Krisp binary and find the new names. (The binary is located at e.g. `~/.config/discord/0.0.88/modules/discord_krisp/discord_krisp.node`; the version number changes frequently.)

The latter can be more difficult to fix and requires inspecting the disassembled binary to see how to patch out the signature check, usually using a tool like Ghidra or Binary Ninja.
