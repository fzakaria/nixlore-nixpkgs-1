From: "JoaquinTrinanes" <JoaquinTrinanes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nushell: NIX_LD and NIX_LD_LIBRARY_PATH not accessible by default
Date: Wed, 20 Mar 2024 15:30:49 +0000
Message-ID: <297449.c2009853257@nixpkgs.nixlore.dev>
In-Reply-To: <297449@nixpkgs.nixlore.dev>
References: <297449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297449#issuecomment-2009853257
X-GitHub-Login: JoaquinTrinanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[You probably don't want nushell as a login shell](https://www.nushell.sh/book/default_shell.html#setting-nu-as-login-shell-linux-bsd-macos), precisely because of issues like this. You're probably missing some relevant env vars like `NIX_PATH`, or even some elements of `PATH` itself.

While we could hardcode or manually handle _some_ of them it's not maintainable in the ~long~ short run and not really a nushell issue, as it happens with any non-POSIX shells ([like fish](https://fishshell.com/docs/current/index.html#default-shell)).

My recommended approach (and the one I use) is starting `nu` from `bash`, after sourcing the relevant files). Adding the following to your `.bashrc` (for example, via `programs.bash.initExtra` in home-manager) will do the trick:

```bash
    if [[ ! $(ps T --no-header --format=comm | grep "^nu$") && -z $BASH_EXECUTION_STRING ]]; then
        shopt -q login_shell && LOGIN_OPTION='--login' || LOGIN_OPTION=''
        exec "${lib.getExe config.programs.nushell.package}" "$LOGIN_OPTION"
    fi
```

Replace `"${lib.getExe config.programs.nushell.package}"` with the correct path if needed.

---

Edit: changed `LOGIN_OPTION='''` to `LOGIN_OPTION=''`. The triple single quote is needed to escape the first quote inside a nix string.
