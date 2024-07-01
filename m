From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 16:16:57 +0000
Message-ID: <307068.rc1661280880@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1661280880
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -71,8 +71,7 @@ def get_dlopen_dependencies(elf: ELFFile) -> List[str]:
>              text = note_desc.decode("utf-8").rstrip("\0")
>              j = json.loads(text)
>              for d in j:
> -                for soname in d["soname"]:
> -                    dependencies.append(soname)
> +                dependencies.append(d["soname"])

```suggestion
                dependencies.append([Path(soname) for soname in d["soname"]])
```
