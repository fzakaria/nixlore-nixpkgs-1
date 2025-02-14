From: "dev-sfuentes" <dev-sfuentes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add KeePassXC program settings
Date: Fri, 14 Feb 2025 15:47:44 +0000
Message-ID: <262631.c2659674665@nixpkgs.nixlore.dev>
In-Reply-To: <262631@nixpkgs.nixlore.dev>
References: <262631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262631#issuecomment-2659674665
X-GitHub-Login: dev-sfuentes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at least for now, if you use home-manager, you can use xdg.configFile like this: home-manager.users.${user.name}.xdg.configFile."keepassxc/keepassxc.ini".text = '''';

For an example, you can look at my repo (ignore the rest of my weird structure xd): https://github.com/Ifaen/NixOS/blob/5b8cc113510d643c889ea3268dbb6157fee1a783/settings/security/keepassxc.nix#L10-L53

Is not ideal because is just forcing the config to be declarative, so hopefully a module could be created. Careful too with keeping the KeeShare section of your original keepassxc.ini, even though iirc I read somewhere that no longer has any use and just hasn't been deleted from the config file when is created, it could have some sensible data. If you look at my code, I just don't have the KeeShare section and works okay.
