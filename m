From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6: Application Menu Does not Refresh List when Applications added/removed
Date: Fri, 01 Mar 2024 19:56:06 +0000
Message-ID: <292632.c1973824651@nixpkgs.nixlore.dev>
In-Reply-To: <292632@nixpkgs.nixlore.dev>
References: <292632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292632#issuecomment-1973824651
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be that when a new `ksycoca6_.....` file is created in the `~/.cache`, plasma just completely ignores it and happily continues to use whichever one it has been using. A workaround (for now) is to manually run `rm ~/.cache/ksycoca*` (or add it to your activation scripts, lol) after every `nixos-rebuild`, and this should take care of things.

Still, it'd be nice to know if this is a NixOS issue, or an upstream issue. Feels like it could be either?
