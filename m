From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: remove Exec=<absolute path> in desktop entries
Date: Wed, 01 May 2024 17:43:58 +0000
Message-ID: <308324.c2088827255@nixpkgs.nixlore.dev>
In-Reply-To: <308324@nixpkgs.nixlore.dev>
References: <308324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308324#issuecomment-2088827255
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only potentially problematic case I can imagine is a GUI app package with a `bin` output. In that case installing `<package>` will only link the `bin` output but the launcher in `out` would not be installed but that is really the opposite issue. We could fix that by moving `share/applications` to `${!outputBin}`  in `multiple-outputs.sh` hook but it is probably extremely rare anyway.

In this case having `bin` output is generally bad for these packages. Even if we install the desktop entry, there are still icons and so on.
