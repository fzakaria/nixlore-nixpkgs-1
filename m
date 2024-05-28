From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Tue, 28 May 2024 10:41:41 +0000
Message-ID: <287923.c2134902249@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2134902249
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...I just realized I forgot to actually apply the `mapAttrsRecursive` part to `v`. I'm also not adding `k` to the resulting path, so it should probably be something like this:
> 
> ```diff
> -                 (mapAttrsRecursive (path: value: "${escape [ sep ] (concatStringsSep "\\" path)}${sep}${mkValueStringDefault {} value}"))
> +                 (mapAttrsRecursive (path: value: "${escape [ sep ] (concatStringsSep "\\" [k] ++ path)}${sep}${mkValueStringDefault {} value}") v)
> ```
I'm getting 
` error: value is a string while a list was expected`
with this, sorry I dont follow, would include the full trace but thats a bit much text for a comment
