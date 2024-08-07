From: "clementpoiret" <clementpoiret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nushell: NIX_LD and NIX_LD_LIBRARY_PATH not accessible by default
Date: Wed, 07 Aug 2024 07:18:47 +0000
Message-ID: <297449.c2272790578@nixpkgs.nixlore.dev>
In-Reply-To: <297449@nixpkgs.nixlore.dev>
References: <297449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297449#issuecomment-2272790578
X-GitHub-Login: clementpoiret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I'm not sure if it's a good practice to do so) For the sake of reference, I simply added the following lines to my `env.nu` to load `/etc/set-environment`:

```nu
# Source /etc/set-environment
bash -c "source /etc/set-environment && env"
    | lines
    | parse "{n}={v}"
    | filter { |x| ($x.n not-in $env) or $x.v != ($env | get $x.n) }
    | where n not-in ["_", "LAST_EXIT_CODE", "DIRS_POSITION"]
    | transpose --header-row
    | into record
    | load-env
```

Edit: even simpler and more robust using https://github.com/tesujimath/nu_plugin_bash_env:

```nu
bash-env /etc/set-environment | load-env
```
