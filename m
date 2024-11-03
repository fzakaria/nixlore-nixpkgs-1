From: "mcmah309" <mcmah309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android avdmanager Using Wrong Java Version
Date: Sun, 03 Nov 2024 17:58:08 +0000
Message-ID: <353444.c2453512312@nixpkgs.nixlore.dev>
In-Reply-To: <353444@nixpkgs.nixlore.dev>
References: <353444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353444#issuecomment-2453512312
X-GitHub-Login: mcmah309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to manually get past this issue with
```console
henry@nixos:~/my_system_config (master)$ echo $JAVA_HOME

henry@nixos:~/my_system_config (master)$ export JAVA_HOME=$(dirname $(dirname $(readlink -f $(which java))))
henry@nixos:~/my_system_config (master)$ echo $JAVA_HOME
/nix/store/5zij17yckck93248rb2grkpm1y3dzy1f-openjdk-21.0.3+9/lib/openjdk
henry@nixos:~/my_system_config (master)$ avdmanager

Usage:
      avdmanager [global options] [action] [action options]
      Global options:
  -s --silent     : Silent mode, shows errors only.
  -v --verbose    : Verbose mode, shows errors, warnings and all messages.
     --clear-cache: Clear the SDK Manager repository manifest cache.
  -h --help       : Help on a specific command.

Valid actions are composed of a verb and an optional direct object:
-   list              : Lists existing targets or virtual devices.
-   list avd          : Lists existing Android Virtual Devices.
-   list target       : Lists existing targets.
-   list device       : Lists existing devices.
- create avd          : Creates a new Android Virtual Device.
-   move avd          : Moves or renames an Android Virtual Device.
- delete avd          : Deletes an Android Virtual Device.
```
