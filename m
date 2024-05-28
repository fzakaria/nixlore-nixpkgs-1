From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: fix evaluation failure when `fonts.packages` contains path
Date: Tue, 28 May 2024 18:11:19 +0000
Message-ID: <315149.c2135844986@nixpkgs.nixlore.dev>
In-Reply-To: <315149@nixpkgs.nixlore.dev>
References: <315149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315149#issuecomment-2135844986
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But, since all font packages in nixpkgs do install fonts into `$out/share/fonts`, I think it is OK to merge this as a fix.

> I don't like this.

If you believe the current fix does not need to be changed, I will not block this from merging. We can merge this and ignore my previous comments. Also, there is already another reason to merge this as is.

> adding "non-standard" fonts to `fonts.packages` is a niche use case.
> However, given that using "non-standard" fonts in steam is probably a niche use case, the current implementation of this PR reaches a better balance between correctness (or use case coverage) and module complexity.

By the way,

> Steam will follow rules in this case that we do not yet know.

I extracted the Fontconfig configuration files from "Steam Linux Runtime 3.0 (sniper)". The configuration properly defines aliases for `serif`, `sans`, and `monospace`. So the result of adding some random fonts to its search path should be pretty predictable, nothing will change.

`steam-run ~/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper/run-in-sniper -- tar -czvf /tmp/fonts.tar.gz /usr/share/fontconfig /etc/fonts`

[fonts.tar.gz](https://github.com/NixOS/nixpkgs/files/15474121/fonts.tar.gz)
