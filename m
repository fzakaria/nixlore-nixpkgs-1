From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: expose services.xserver.displayManager.importedVariables
Date: Sun, 23 Jun 2024 18:44:21 +0000
Message-ID: <322000.c2185266883@nixpkgs.nixlore.dev>
In-Reply-To: <322000@nixpkgs.nixlore.dev>
References: <322000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322000#issuecomment-2185266883
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Won't moving them to default make them easily overridable, which can cause trouble, for example if someone just specifies:

```nix
services.xserver.displayManager.importedVariables = [ "PATH" ];
```

I am not sure if the default values will be applied then.
