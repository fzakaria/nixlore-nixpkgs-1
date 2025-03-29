From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3: Creates empty folder ~/.config/i3 on bootup, causing ~/.i3 to be ignored
Date: Sat, 29 Mar 2025 20:50:21 +0000
Message-ID: <394083.c2764237756@nixpkgs.nixlore.dev>
In-Reply-To: <394083@nixpkgs.nixlore.dev>
References: <394083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394083#issuecomment-2764237756
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure that we are not creating the config directory in our NixOS module.

`i3-config-wizard` seems to create the directory before displaying anything though: https://github.com/i3/i3/blob/44b67d1126d4e6ad68598bcd5d7e7c4a44f039ee/i3-config-wizard/main.c#L847

The observed behaviour is indeed unfortunate in the NixOS context. Should be reported upstream and we might want to patch this ourselves.

> ¹) This can be confirmed by e.g. creating a user activation script and playing around a bit with different combinations of `ls -l ~/.config` and `sleep XX`. In particular, if a user activation script is used to set up dotfiles like `.i3/config` in the home dir in the first place, there ends up being a race.

How are you running your user activation script? If it's a user service, you should consider using a system service to ensure it is run before i3. You could also use the `home-manager` NixOS module to deploy your dotfiles.
