From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libui: use `g_strcasecmp` instead of `strcasecmp`
Date: Thu, 30 Jan 2025 13:52:05 +0000
Message-ID: <375584.c2624576025@nixpkgs.nixlore.dev>
In-Reply-To: <375584@nixpkgs.nixlore.dev>
References: <375584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375584#issuecomment-2624576025
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it is just

```nix
  postPatch = ''
    substituteInPlace unix/uipriv_unix.h --replace-fail "string.h" "strings.h"
  '';
```
And it instantly works. No further trickery required. Both GCC and Clang. (Testing with musl libc right now..)

Besides that I don't really get why citing a standard is "silly".
