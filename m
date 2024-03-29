From: "runeksvendsen" <runeksvendsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Libsystem: remove broken `postFetch` step in `darling.src`
Date: Fri, 29 Mar 2024 11:46:20 +0000
Message-ID: <299969.c2027128868@nixpkgs.nixlore.dev>
In-Reply-To: <299969@nixpkgs.nixlore.dev>
References: <299969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299969#issuecomment-2027128868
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

@wegank  That's one option. Alternatively, we could keep just the part that merges the two directories. Something like:

```nix
postFetch = ''
  cd $out

  # The archive contains both `src/opendirectory` and `src/OpenDirectory`.
  # If `src/opendirectory` and `src/OpenDirectory` refer to different
  # things, then combine them into `src/OpenDirectory` to match the result
  # on case-insensitive filesystems.
  if [ "$(stat -c %i src/opendirectory)" != "$(stat -c %i src/OpenDirectory)" ]; then
    mv src/opendirectory/* src/OpenDirectory/
    rmdir src/opendirectory
  fi
'';
```
