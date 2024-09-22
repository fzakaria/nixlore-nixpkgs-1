From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VS Code show blank transparent dialog (Wayland) & show wrong color (X11)
Date: Sun, 22 Sep 2024 11:55:47 +0000
Message-ID: <326510.c2366749110@nixpkgs.nixlore.dev>
In-Reply-To: <326510@nixpkgs.nixlore.dev>
References: <326510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326510#issuecomment-2366749110
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can make it the default for yourself by using

```nix
enviroment.systemPackages = [
  (pkgs.vscode.override {
    # fix of theme error in X11
    commandLineArgs = ''--force-color-profile=srgb'';
  })
];
```

(no need to put it in argv.json)

I am not sure if it would be feasible and appropriate to force `srgb` color profile for all users, especially if the bug occurs only in X11 and in a specific DE.
