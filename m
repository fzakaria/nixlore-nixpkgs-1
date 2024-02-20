From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fix krisp module
Date: Tue, 20 Feb 2024 21:49:27 +0000
Message-ID: <290077.rc1496569941@nixpkgs.nixlore.dev>
In-Reply-To: <290077.patch.f8d61c37dbf2@nixpkgs.nixlore.dev>
References: <290077@nixpkgs.nixlore.dev> <290077.patch.f8d61c37dbf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290077#discussion_r1496569941
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/fix-krisp.py b/pkgs/applications/networking/instant-messengers/discord/fix-krisp.py
> @@ -0,0 +1,114 @@
> [...]
> +    print("[Nix] Krisp not found")
> +    getKrisp()
> +
> +elf = ELFFile(open(executable, "rb"))
> +symtab = elf.get_section_by_name('.symtab')
> +
> +krisp_initialize_address = symtab.get_symbol_by_name("_ZN7discord15KrispInitializeEv")[0].entry.st_value
> +isSignedByDiscord_address = symtab.get_symbol_by_name("_ZN7discord4util17IsSignedByDiscordERKNSt2Cr12basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEE")[0].entry.st_value

a note about how these were derived could be useful in the future:

```suggestion

# see e.g. `objdump -t | grep IsSignedByDiscord`
krisp_initialize_address = symtab.get_symbol_by_name("_ZN7discord15KrispInitializeEv")[0].entry.st_value
isSignedByDiscord_address = symtab.get_symbol_by_name("_ZN7discord4util17IsSignedByDiscordERKNSt2Cr12basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEE")[0].entry.st_value
```
