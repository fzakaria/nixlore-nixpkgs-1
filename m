From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: guix: ~/.guix-home/profile/etc/profile not sourced
Date: Wed, 07 Feb 2024 13:03:07 +0000
Message-ID: <286990.c1932006144@nixpkgs.nixlore.dev>
In-Reply-To: <286990@nixpkgs.nixlore.dev>
References: <286990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286990#issuecomment-1932006144
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, I understand the problem better:

guix home generates the following file:
```
$ cat ~/.profile
HOME_ENVIRONMENT=$HOME/.guix-home
. $HOME_ENVIRONMENT/setup-environment
$HOME_ENVIRONMENT/on-first-login
```

Which in turn, is somehow sourced by the login process. However, the environment variables returned from the `.` are not propagated, as if you were to do `export FOO=BAR`
