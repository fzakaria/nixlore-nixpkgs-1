From: "balataca" <balataca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: ventoy - `ventoy-gui` doesn't run
Date: Thu, 24 Oct 2024 20:15:43 +0000
Message-ID: <332703.c2436260056@nixpkgs.nixlore.dev>
In-Reply-To: <332703@nixpkgs.nixlore.dev>
References: <332703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332703#issuecomment-2436260056
X-GitHub-Login: balataca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @chewblacka, I had the same issues as you after installing ventoy or ventoy-full:

* No desktop file created
* Unable to run `ventoy-gui` command, also I couldn't get any output.

To fix this issues I just had to add these options to the package:
```
environment.systemPackages = with pkgs; [
    (ventoy.override {
      defaultGuiType = "gtk3";
      withGtk3 = true;
    })
];
```

I am using GNOME as my DE, so that's why I used `gtk3`, but if you use kde for example you have to change this to:
```
environment.systemPackages = with pkgs; [
    (ventoy.override {
      defaultGuiType = "qt5";
      withQt5 = true;
    })
];
```
