From: "alisonjenkins" <alisonjenkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use Blu-ray menus in VLC due to error complaining Java is missing
Date: Mon, 24 Jun 2024 07:34:35 +0000
Message-ID: <321924.c2185811737@nixpkgs.nixlore.dev>
In-Reply-To: <321924@nixpkgs.nixlore.dev>
References: <321924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321924#issuecomment-2185811737
X-GitHub-Login: alisonjenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Along with that package overlay I found that I needed the following in my configuration.nix:
> 
> ```
>   programs.java = {
>     enable = true;
>     package = pkgs.jdk17;
>   };
> ```
> 
> After rebuilding and rebooting, VLC was able to pick up everything it needed.

Hey @Jdogzz,

Thanks for sharing. I just tried this with my config and unfortunately mine still does not work. Do you have your configs in git somewhere so I can compare to see if I can see why mine isn't working?

To detail what I just tried:

1. Adjust my `programs.java` package to be `pkgs.jdk17`.
2. Unset JAVA_HOME in environment.
3. Ran nixos-rebuild boot.
4. Rebooted
5. Confirmed `JAVA_HOME` was set to the jdk17 JVM.
6. Ran VLC and attempted to load the Blu-ray menus.
7. Got the same error stating the JVM could not be found.

Edit: My configs are [here](https://github.com/alisonjenkins/nix-config) if anyone wants to look at them.

Thanks,

Alison Jenkins
