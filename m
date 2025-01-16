From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: january 2025 releases
Date: Thu, 16 Jan 2025 12:51:07 +0000
Message-ID: <374284.rc1918456218@nixpkgs.nixlore.dev>
In-Reply-To: <374284@nixpkgs.nixlore.dev>
References: <374284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374284#discussion_r1918456218
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -77,7 +78,9 @@ async def run_update_script(nixpkgs_root: str, merge_lock: asyncio.Lock, temp_di
>          eprint(f"--- SHOWING ERROR LOG FOR {package['name']} ----------------------")
>          eprint()
>          eprint(e.stderr.decode('utf-8'))
> -        with open(f"{package['pname']}.log", 'wb') as logfile:
> +        with open(f"{package['pname']}.out.log", 'wb') as logfile:

@jtojnar would you mind taking a look at this commit?  It was useful for me to debug dotnet stuff which often writes to stdout.

I had originally omitted the .log extension, but it's in `.gitignore`, so I decided to keep it.

I think ideally this would write both streams to a single temporary log file, but that's likely a bigger change.  I can drop this commit if anyone has any concerns.
