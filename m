From: "vancluever" <vancluever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: less error on default configuration if missing vim on path
Date: Sat, 07 Sep 2024 03:16:49 +0000
Message-ID: <319128.c2335019589@nixpkgs.nixlore.dev>
In-Reply-To: <319128@nixpkgs.nixlore.dev>
References: <319128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319128#issuecomment-2335019589
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shaver so what I've done, is:

In my system config:

```
programs.less.lessopen = null;
```

And then in my home-manager config:

```
home = {
  packages = [ pkgs.nvimpager ];
  sessionVariables = {
    LESSOPEN = "|${lesspipe}/bin/lesspipe.sh %s";
  };
};
```

Note that the `lesspipe` referenced here is aliased to the lesspipe package in my PR.

As mentioned, the changes to lesspipe upstream pull in nvimpager along with the other preferred colorizers, see https://github.com/wofr06/lesspipe/commit/511bc528ee5ab786aef62629e8509e67e88d5152. So no extra config is necessary.
