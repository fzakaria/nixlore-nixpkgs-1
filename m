From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove `pkgs.stdenv` from `storeContents` to minify docker-container.nix.
Date: Fri, 19 Jan 2024 09:11:42 +0000
Message-ID: <279730.c1900028494@nixpkgs.nixlore.dev>
In-Reply-To: <279730@nixpkgs.nixlore.dev>
References: <279730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279730#issuecomment-1900028494
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is the uncompressed closure size of `stdenv` on disk.
```
$ nix path-info -sSh $(nix-build -E "with import <nixpkgs> {} ; stdenv" --no-out-link)
/nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux	  49.8K	 320.6M
```
That is not what can be saved in the resulting compressed iso image with your proposal. Due to compression and , as you say, because some derivations are still shared with the rest of the image. We should document here how much size actually can be saved to let people see whether or not this is worth a change.
