From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update: Capture stdout in failure logs
Date: Thu, 13 Mar 2025 08:30:02 +0000
Message-ID: <389336.rc1993012281@nixpkgs.nixlore.dev>
In-Reply-To: <389336.patch.e677a7cebe48@nixpkgs.nixlore.dev>
References: <389336@nixpkgs.nixlore.dev> <389336.patch.e677a7cebe48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389336#discussion_r1993012281
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -228,24 +230,23 @@ async def run_update_script(
> [...]
>              eprint()
>              eprint(
>                  f"--- SHOWING ERROR LOG FOR {package['name']} ----------------------"
>              )
>              eprint()
> -            eprint(e.stderr.decode("utf-8"))
> +            eprint(e.stdout.decode("utf-8"))
>              with open(f"{package['pname']}.log", "wb") as logfile:

This would than read instead of write.
