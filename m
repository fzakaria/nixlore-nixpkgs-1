From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.timeout does not work with systemd-boot
Date: Thu, 28 Dec 2023 09:34:40 +0000
Message-ID: <266147.c1870987352@nixpkgs.nixlore.dev>
In-Reply-To: <266147@nixpkgs.nixlore.dev>
References: <266147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266147#issuecomment-1870987352
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. I use

```
boot.loader = {
	systemd-boot.enable = true;
	efi.canTouchEfiVariables = true;
	# timeout = 5; # not set as NixOS defaults to 5 seconds
};
```

and the default boot entry gets activated unless I stop it. Works on NixOS 23.05 and 23.11.
