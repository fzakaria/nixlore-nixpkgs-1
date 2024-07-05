From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.kde-cli-tools: install a symlink to kdesu in bin
Date: Fri, 05 Jul 2024 12:53:27 +0000
Message-ID: <324779.c2210827119@nixpkgs.nixlore.dev>
In-Reply-To: <324779@nixpkgs.nixlore.dev>
References: <324779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324779#issuecomment-2210827119
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just use pkexec or something?

Because kdesu has other features. For instance, it can remember the password.
```console
$ kdesu --help
Usage: kdesu [options] command
Runs a program with elevated privileges.

Options:
  -h, --help                 Displays help on commandline options.
  --help-all                 Displays help, including generic Qt options.
  -v, --version              Displays version information.
  --author                   Show author information.
  --license                  Show license information.
  --desktopfile <file name>  The base file name of the desktop entry for this
                             application.
  -c <command>               Specifies the command to run as one string
  -f <file>                  Run command under target uid if <file> is not
                             writable
  -u <user>                  Specifies the target uid
  -n                         Do not keep password
  -s                         Stop the daemon (forgets all passwords)
  -t                         Enable terminal output (no password keeping)
  -p <prio>                  Set priority value: 0 <= prio <= 100, 0 is lowest
  -r                         Use realtime scheduling
  --noignorebutton           Do not display ignore button
  -i <icon name>             Specify icon to use in the password dialog
  -d                         Do not show the command to be run in the dialog
  --attach <winid>           Makes the dialog transient for an X app specified
                             by winid
  --embed <winid>            Embed into a window

Arguments:
  command                    Specifies the command to run as separate arguments

$ kdesu -u mike gvim
```
![image](https://github.com/NixOS/nixpkgs/assets/1217934/8642fa32-fb23-4181-ac73-7eccf6ba7f3f)
