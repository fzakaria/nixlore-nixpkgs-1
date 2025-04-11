From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: the wrapper fails to build with `extraPrefsFiles` as a list of relative paths
Date: Fri, 11 Apr 2025 11:56:58 +0000
Message-ID: <397907.c2796704307@nixpkgs.nixlore.dev>
In-Reply-To: <397907@nixpkgs.nixlore.dev>
References: <397907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397907#issuecomment-2796704307
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper uses builtins.toString to convert the path to a string and then uses the strings in the script. So only the path in the store can be used. `./firefox.js` is not added to the stroe and `"${./firefox.js}"` force the file to be added to the store. `environment.etc` uses [the same trick](https://github.com/NixOS/nixpkgs/blob/6f061f35682410185d9a1582601e9241bfa6ad96/nixos/modules/system/etc/etc.nix#L62).
