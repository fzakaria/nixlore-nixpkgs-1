From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama systemd service hardening is too agressive
Date: Tue, 30 Jul 2024 15:54:34 +0000
Message-ID: <331069.c2258682767@nixpkgs.nixlore.dev>
In-Reply-To: <331069@nixpkgs.nixlore.dev>
References: <331069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331069#issuecomment-2258682767
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also try nuking the DevicePolicy altogether if the suggestions above do not work:

```
systemd.services.ollama.serviceConfig = {
  DeviceAllow = lib.mkForce [ ];
  DevicePolicy = lib.mkForce "auto";
};
