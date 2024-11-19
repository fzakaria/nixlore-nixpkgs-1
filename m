From: "dravenk" <dravenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker setting `extraOptions` does not pass arguments and causes startup failure
Date: Tue, 19 Nov 2024 17:32:00 +0000
Message-ID: <354545.c2486336226@nixpkgs.nixlore.dev>
In-Reply-To: <354545@nixpkgs.nixlore.dev>
References: <354545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354545#issuecomment-2486336226
X-GitHub-Login: dravenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

settings should be like this.
```nix
virtualisation.docker.daemon.settings.registry-mirrors = [ "https://xxx.xxx.xxx" ];
```

The following configuration `daemon.json` are automatically generated. Although `daemon.json` seems to be correct, when using docker command, it was found that dockerd did not use the correct image configuration
```json
  "registry-mirrors": [
    "https://xxx.xxx.xxx"
  ]
```
