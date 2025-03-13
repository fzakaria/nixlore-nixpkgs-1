From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update: Capture stdout in failure logs
Date: Thu, 13 Mar 2025 08:28:52 +0000
Message-ID: <389336.rc1993010430@nixpkgs.nixlore.dev>
In-Reply-To: <389336.patch.e677a7cebe48@nixpkgs.nixlore.dev>
References: <389336@nixpkgs.nixlore.dev> <389336.patch.e677a7cebe48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389336#discussion_r1993010430
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -228,24 +230,23 @@ async def run_update_script(
>              f"UPDATE_NIX_ATTR_PATH={package['attrPath']}",
>              *update_script_command,
>              stdout=asyncio.subprocess.PIPE,
> -            stderr=asyncio.subprocess.PIPE,
> +            stderr=asyncio.subprocess.STDOUT,

If we end up writing everything into the logfile anyway, can we not just pass the file descriptor to the log file instead of using a pipe that has a limited log buffer size and could end up blocking the execution?
