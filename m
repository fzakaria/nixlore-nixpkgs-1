From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clerk: fix reference to wrapped binary in wrapper
Date: Sat, 21 Dec 2024 14:51:06 +0000
Message-ID: <367117.c2558142766@nixpkgs.nixlore.dev>
In-Reply-To: <367117@nixpkgs.nixlore.dev>
References: <367117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367117#issuecomment-2558142766
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping for maintainers @anderspapitto and @wineee.

Building before and after this change and running `diff -r old/ new/` results in

~~~diff
diff -r old/bin/clerk new/bin/clerk
39c39
< exec -a "$0" "./.clerk-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/mfv9g2lbpiz20yzfpnk8x9yxfpv6j4kw-clerk-0-unstable-2024-02-20/bin/.clerk-wrapped"  "$@"
diff -r old/bin/clerk_rating_client new/bin/clerk_rating_client
39c39
< exec -a "$0" "./.clerk_rating_client-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/mfv9g2lbpiz20yzfpnk8x9yxfpv6j4kw-clerk-0-unstable-2024-02-20/bin/.clerk_rating_client-wrapped"  "$@"
diff -r old/lib/systemd/user/clerk_rating_client.service new/lib/systemd/user/clerk_rating_client.service
7c7
< ExecStart=/nix/store/08daa6vf6wmhl2sdcav3cjlkbcanip0m-clerk-0-unstable-2024-02-20/bin/clerk_rating_client
---
> ExecStart=/nix/store/mfv9g2lbpiz20yzfpnk8x9yxfpv6j4kw-clerk-0-unstable-2024-02-20/bin/clerk_rating_client
diff -r old/share/systemd/user/clerk_rating_client.service new/share/systemd/user/clerk_rating_client.service
7c7
< ExecStart=/nix/store/08daa6vf6wmhl2sdcav3cjlkbcanip0m-clerk-0-unstable-2024-02-20/bin/clerk_rating_client
---
> ExecStart=/nix/store/mfv9g2lbpiz20yzfpnk8x9yxfpv6j4kw-clerk-0-unstable-2024-02-20/bin/clerk_rating_client
~~~
