From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pritunl-client: systemd service and client desktop don't exist.
Date: Thu, 12 Jun 2025 17:10:28 +0000
Message-ID: <414178.c2967618147@nixpkgs.nixlore.dev>
In-Reply-To: <414178@nixpkgs.nixlore.dev>
References: <414178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414178#issuecomment-2967618147
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pritunl-client` package does include a suitable systemd service, but I didn't think it was worth it to add a `module` only to enable it.
You can do it yourself like this:
```nix
  systemd.packages = [pkgs.pritunl-client];  # make services part of the systemd environment
  systemd.targets.multi-user.wants = ["pritunl-client.service"];  # enable it on startup, or you can manually `systemctl start pritunl-client.service`
```

The package also contains `pritunl-client-electron.service`; if you just install it in your environment, it'll be made available in your DE's menus:
```nix
  environment.systemPackages = [pkgs.pritunl-client];
```

Please, lmk if the above doesn't work for you
