From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 28 Aug 2024 13:13:55 +0000
Message-ID: <331150.c2315286989@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2315286989
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm doing a bisect of NexusMods.App using this PR's branch to investigate Avalonia crash. I have a few steps left, but most likely the reason is Avalonia version upgrade and/or changes linked to it. Most likely it's this commit:
>
> ```
> commit 8c9015470ed4641a8e1b171b5916191507cb4bbf
> Author: erri120 <erri120@protonmail.com>
> Date:   Thu Apr 25 16:50:55 2024 +0200
> 
>     Upgrade Avalonia to 11.1.0 beta2 (#1272)
>     
>     * Upgrade dependencies
>     
>     * Fix upgrade issues
> ```
Yep, that's [it](https://github.com/Nexus-Mods/NexusMods.App/commit/8c9015470ed4641a8e1b171b5916191507cb4bbf). The commit itself doesn't look suspicious to me, it just updates packages. So it must be some change inside Avalonia causing this.
