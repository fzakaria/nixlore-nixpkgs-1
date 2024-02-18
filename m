From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: warn on ambiguous password settings
Date: Sun, 18 Feb 2024 04:30:33 +0000
Message-ID: <287506.c1950958990@nixpkgs.nixlore.dev>
In-Reply-To: <287506@nixpkgs.nixlore.dev>
References: <287506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287506#issuecomment-1950958990
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm getting this warning now, but unless the _behavior_ of these options has changed over the last 18 months or so i'm very _intentionally_ setting both options:
```nix
users.users.colin = {
  # initial password is empty, in case anything goes wrong.
  # if `colin-passwd` (a password hash) is successfully found/decrypted, that becomes the password at boot.
  initialPassword = "";
  hashedPasswordFile = config.sops.secrets.colin-passwd.path;
};
```

the setup for providing the hashed password file here requires that `sops` (secrets provisioning) and impermanence and any other relevant activation script is is aware of eachother and ordered correctly. if not, and i _only_ provide `hashedPasswordFile`, then a bad update locks me out. and so, i quite intentionally leave myself this escape hatch after having benefited from it in the past.

warning message is a great idea because plenty of people experience exactly the _reverse_ of me here: but is there a way i can silence the warning for my own usecase?

thanks... & sorry to be "that spacebar heater guy"
![XKCD "workflow" comic](https://imgs.xkcd.com/comics/workflow.png)
