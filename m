From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dotnet: october 2024 releases
Date: Sun, 13 Oct 2024 08:40:36 +0000
Message-ID: <348077.rc1798168825@nixpkgs.nixlore.dev>
In-Reply-To: <348077.patch.e81b7d4f57ea@nixpkgs.nixlore.dev>
References: <348077@nixpkgs.nixlore.dev> <348077.patch.e81b7d4f57ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348077#discussion_r1798168825
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -24,15 +25,17 @@ async def check_subprocess(*args, **kwargs):
>      Emulate check argument of subprocess.run function.
>      """
>      process = await asyncio.create_subprocess_exec(*args, **kwargs)
> +    stdout, stderr = await process.communicate()
>      returncode = await process.wait()

We can just use `process.returncode` – `communicate` already waits for the process to terminate.

https://docs.python.org/3/library/asyncio-subprocess.html
