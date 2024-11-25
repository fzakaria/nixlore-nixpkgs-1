From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitstatus on x86_64-darwin
Date: Mon, 25 Nov 2024 23:29:05 +0000
Message-ID: <358116.c2499242904@nixpkgs.nixlore.dev>
In-Reply-To: <358116@nixpkgs.nixlore.dev>
References: <358116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358116#issuecomment-2499242904
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix log /nix/store/blbb8bhxqhpaif73xqnw0n0msf3k5fhl-libgit2-1.8.4`
> /nix/store/6paqqjczjfv8z2i6qr7gdfq21n0rbglr-cmake-3.30.5/nix-support/setup-hook: line 189: grep: command not found
> /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh: line 201: grep: command not found

both disable failures. the first uses `|| true` and the second disables `pipefail` which allows the build to succeed with a broken `propagated-build-inputs`



https://github.com/NixOS/nixpkgs/blob/b718c275a9860ac3da020a181c3fc3e9b87d530c/pkgs/build-support/setup-hooks/multiple-outputs.sh#L195-L203


https://github.com/NixOS/nixpkgs/blob/b718c275a9860ac3da020a181c3fc3e9b87d530c/pkgs/by-name/cm/cmake/check-pc-files-hook.sh#L1-L16
