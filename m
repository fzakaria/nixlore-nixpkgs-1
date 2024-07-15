From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchelfHook: Add dependencies for '.note.dlopen' to rpath
Date: Mon, 15 Jul 2024 00:26:06 +0000
Message-ID: <325126.rc1677236804@nixpkgs.nixlore.dev>
In-Reply-To: <325126.patch.2b13cc2438c0@nixpkgs.nixlore.dev>
References: <325126@nixpkgs.nixlore.dev> <325126.patch.2b13cc2438c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325126#discussion_r1677236804
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -38,21 +40,42 @@ def is_dynamic_executable(elf: ELFFile) -> bool:
> [...]
> +    https://systemd.io/ELF_DLOPEN_METADATA/
> +    """
> +    dependencies = []
> +    for section in elf.iter_sections():
> +        if not isinstance(section, NoteSection) or section.name != ".note.dlopen":
> +            continue
> +        for note in section.iter_notes():
> +            if note["n_type"] != 0x407C0C0A or note["n_name"] != "FDO":

Both `0x407C0C0A` and `FDO` (which is short for Free Desktop Org) are documented at https://github.com/systemd/systemd/blob/main/docs/ELF_DLOPEN_METADATA.md.
