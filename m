From: "neurolag" <neurolag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` and `nix build` use different TMPDIR for builddirs
Date: Wed, 10 Apr 2024 13:11:43 +0000
Message-ID: <293114.c2047509070@nixpkgs.nixlore.dev>
In-Reply-To: <293114@nixpkgs.nixlore.dev>
References: <293114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293114#issuecomment-2047509070
X-GitHub-Login: neurolag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On OSes other than NixOS, I was able to work around this issue by editing the `nix-daemon` service:
```sh
sudo systemctl edit nixos-daemon.service;
sudo systemctl restart nixos-daemon.service;
```

And adding the following overrides to the service definition:

```ini
[Service]
Environment=TMPDIR=/var/tmp/nix
ExecStartPre=mkdir -p $TMPDIR
```
