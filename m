From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luarocks-packages-updater runs into rate limits
Date: Tue, 12 Nov 2024 13:30:51 +0000
Message-ID: <347478.c2470536923@nixpkgs.nixlore.dev>
In-Reply-To: <347478@nixpkgs.nixlore.dev>
References: <347478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347478#issuecomment-2470536923
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `--debug=DEBUG` to have more info https://github.com/NixOS/nixpkgs/issues/339236#issuecomment-2335589466.
the 403 seems like an error on your side: are you using the correct token ? are you some weird network ? and so on. 
First try to make it work with `--proc=1`.
Also at the moment there seems to be an issue with `lpeg` so you could remove it from maintainers/scripts/luarocks-packages.csv
https://github.com/NixOS/nixpkgs/issues/339236#issuecomment-2470525626 or pass an alternate csv file to the updater with `-i`
