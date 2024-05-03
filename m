From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.udev.extraRules doesnt work with udev rules that use uaccess
Date: Fri, 03 May 2024 06:25:01 +0000
Message-ID: <308681.c2092380710@nixpkgs.nixlore.dev>
In-Reply-To: <308681@nixpkgs.nixlore.dev>
References: <308681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308681#issuecomment-2092380710
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If possible, we could change extraRules to just use a lower priority that allows uaccess (thought that may have unwanted side effects since people may actually expect it to run at the very end).

Changing  the default priority will surely result in a series of subtle breackages, so, hard no.
As you said, we may add another option with lower priority or specify a custom priority (this could be done with an attrset or even exploiting the merging algorithm), though it's already pretty easy to do with the existing options:
```
services.udev.packages = lib.singleton (pkgs.writeTextFile
      { name = "my-rules";
        text = ''
         <rules>
        '';
        destination = "/etc/udev/rules.d/<priority>-my.rules";
      });
```
> At the very least it would be ideal to have the behavior/caveat clearly documented in services.udev.extraRules option

Well, `extraRules` already says the rules are going to be added to 99-local.rules, so maybe the description could mention uaccess specifically?

IMHO the real problem is that the uaccess mechanism is not documented anywhere in systemd: I had no idea it required a specific priority and the only way to know is to look at the implementation.
