From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Sat, 09 Nov 2024 21:54:02 +0000
Message-ID: <354161.rc1835533721@nixpkgs.nixlore.dev>
In-Reply-To: <354161.rc1832507560@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.rc1832507560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r1835533721
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teamspeak3/package.nix b/pkgs/by-name/te/teamspeak3/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    # Run the installer script non-interactively
> +    echo -e '\ny' | PAGER=cat sh -e $src
> +
> +    # Delete unecessary libraries - these are provided by nixos.
> +    pushd TeamSpeak3-Client-linux_amd64/
> +
> +    # I hate `find`.
> +    find . -\( -name '*.so' -or -name '*.so.*' -\) -print0 | xargs -0 rm

I tried it; it seems to work?

```
$ rg find pkgs/by-name/te/teamspeak3/package.nix 
60:  # it's looking for a dependency and didn't find it. Check the script and make
77:    find . -\( -name '*.so' -or -name '*.so.*' -\) -delete
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A teamspeak3 --option builders ''
/nix/store/hx12r49pbb533in5yvz96qq17a4f54vf-teamspeak3-3.6.2
$ ls -R /nix/store/hx12r49pbb533in5yvz96qq17a4f54vf-teamspeak3-3.6.2 | rg '\.so'
$
```

Is there something else that should be being deleted here?
