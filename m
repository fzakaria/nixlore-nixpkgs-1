From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Fri, 02 May 2025 20:16:55 +0000
Message-ID: <386514.rc2072105534@nixpkgs.nixlore.dev>
In-Reply-To: <386514.rc2071819879@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev> <386514.rc2071819879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#discussion_r2072105534
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -413,6 +418,8 @@ async def populate_queue(
>          ready_packages = list(sorter.get_ready())
>          eprint(f"Enqueuing group of {len(ready_packages)} packages")
>          for package in ready_packages:
> +            if package == "":
> +                continue
>              await packages_to_update.put(attr_packages[package])

I did not really like the empty magic string, switched it to a constant to make the behaviour more explicit.

I opted to keep the continue since I find it slightly more aesthetically pleasing than negation and increased nesting.
