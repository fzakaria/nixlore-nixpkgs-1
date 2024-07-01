From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 16:16:10 +0000
Message-ID: <307068.rc1661280109@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1661280109
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -40,21 +40,21 @@ def is_dynamic_executable(elf: ELFFile) -> bool:
> [...]
>      # This convoluted code is here on purpose. For some reason, using
>      # elf.get_section_by_name(".dynamic") does not always return an
>      # instance of DynamicSection, but that is required to call iter_tags
>      for section in elf.iter_sections():
>          if isinstance(section, DynamicSection):
>              for tag in section.iter_tags('DT_NEEDED'):
> -                dependencies.append(tag.needed)
> +                dependencies.append([ tag.needed ])

```suggestion
                dependencies.append([Path(tag.needed)])
```
