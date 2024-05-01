From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: remove Exec=<absolute path> in desktop entries
Date: Wed, 01 May 2024 17:28:16 +0000
Message-ID: <308324.c2088806808@nixpkgs.nixlore.dev>
In-Reply-To: <308324@nixpkgs.nixlore.dev>
References: <308324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308324#issuecomment-2088806808
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we generally do not want absolute paths in application launcher desktop files precisely for that reason. All methods that install a package so that the launcher is `XDG_DATA_DIRS` will also put the programs on `PATH` so having to do a `PATH` lookup is not an issue.

The only potentially problematic case I can imagine is a GUI app package with a `bin` output. In that case installing `<package>` will only link the `bin` output but the launcher in `out` would not be installed but that is really the opposite issue. We could fix that by moving `share/applications` to `${!outputBin}`  in `multiple-outputs.sh` hook but it is probably extremely rare anyway.
