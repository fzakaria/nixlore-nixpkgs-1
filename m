From: "runeksvendsen" <runeksvendsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Libsystem: remove broken `postFetch` step in `darling.src`
Date: Fri, 29 Mar 2024 13:16:41 +0000
Message-ID: <299969.c2027234552@nixpkgs.nixlore.dev>
In-Reply-To: <299969@nixpkgs.nixlore.dev>
References: <299969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299969#issuecomment-2027234552
X-GitHub-Login: runeksvendsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The files should already be extracted before `postFetch` in `fetchzip`, so no need to `tar -xzf $renamed` again. I think something like the following would be sufficient.
> 
> ```nix
> postFetch = ''
>   rm -rf $out/src/{OpenDirectory,opendirectory}
> '';
> ```

> There may also be a hash mismatch if, on a case-insensitive system, `unpackFile` is not deterministic between `$out/src/opendirectory` and `$out/src/OpenDirectory`. Keeping just the part that merges the two directories does not prevent this.

Good point on the hash mismatch depending on whether the file system is case sensitive or not.

Question: when are the files hashed? I presume the file specified by `url` is fetched, unpacked and then hashed (without running any step in-between). But I can't tell from browsing the code, since I can't find the code that `unpackFile` runs. I end up here https://github.com/NixOS/nixpkgs/blob/0b672c78ab67e9611f66714a5016ce37bd19a4d4/pkgs/stdenv/generic/setup.sh#L881 where I can't tell where `unpackCmd` is defined.
