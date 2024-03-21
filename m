From: "pacjo" <pacjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nushell: NIX_LD and NIX_LD_LIBRARY_PATH not accessible by default
Date: Thu, 21 Mar 2024 12:52:03 +0000
Message-ID: <297449.c2012208371@nixpkgs.nixlore.dev>
In-Reply-To: <297449@nixpkgs.nixlore.dev>
References: <297449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297449#issuecomment-2012208371
X-GitHub-Login: pacjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You probably don't want nushell as a login shell, precisely because of issues like this. You're probably missing some relevant env vars like NIX_PATH, or even some elements of PATH itself.

Funny, I've seen this mentioned several times (along with POSIX compliance), but it didn't occur to me, that's exacly what I did.

Also shouldn't `LOGIN_OPTION='''` be just `LOGIN_OPTION=''`? I've spent way too much time debugging this, but now it works.

Here's my (trimmed) home-manager config, If anyone stumbles upon this issue:
```
  home-manager.users.<username> = { 
    programs = {
      bash = {
        enable = true;

        initExtra = "
if [[ ! $(ps T --no-header --format=comm | grep \"^nu$\") && -z $BASH_EXECUTION_STRING ]]; then
    shopt -q login_shell && LOGIN_OPTION='--login' || LOGIN_OPTION=''
    exec \"${lib.getExe unstable.pkgs.nushell}\" \"$LOGIN_OPTION\"
fi
        ";
      };

      nushell = {
        enable = true;
        package = unstable.pkgs.nushell;

        configFile.text = "
$env.config = {
  show_banner: false
  shell_integration: true
}
        ";
      };
    };
  };
```
this and `nushell` in system packages, with default shell unset.

So if it's not nushell's fault, closing?
