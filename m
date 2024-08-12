From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: add keep_libc flag
Date: Mon, 12 Aug 2024 21:56:39 +0000
Message-ID: <332617.rc1714410138@nixpkgs.nixlore.dev>
In-Reply-To: <332617.patch.fffe7afc229f@nixpkgs.nixlore.dev>
References: <332617@nixpkgs.nixlore.dev> <332617.patch.fffe7afc229f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332617#discussion_r1714410138
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -267,16 +267,21 @@ def auto_patchelf_file(path: Path, runtime_deps: list[Path], append_rpaths: list
> [...]
> +            is_libc = (libc_lib / candidate).is_file()
> +
>              if candidate.is_absolute() and candidate.is_file():
>                  was_found = True
>                  break
> +            elif is_libc and not keep_libc:
> +                was_found = True
> +                break

Can you add to the comment above to include this condition?
