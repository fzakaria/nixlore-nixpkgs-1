From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add high-level gsettings module
Date: Fri, 21 Jun 2024 06:00:59 +0000
Message-ID: <321438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321438
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that https://github.com/NixOS/nixpkgs/issues/54150 was implemented in https://github.com/NixOS/nixpkgs/pull/234615 thanks to @linsui, we can implement a high-level GSettings module as a replacement for `extraGSettingsOverrides`.

I imagine something like

```nix
programs.gsettings = {
  checkAgainst = [ pkgs.gsettings-desktop-schemas ];
  settings = {
    "org/gnome/desktop/background" = {
       primary-color = "#000000";
    };
  };
};
```

which would turn into something like

```nix
programs.dconf = {
  enable = true;
  profiles.user.databases = [
    {
      settings = {
        "org/gnome/desktop/background" = {
           primary-color = "#000000";
        };
      };
    }
  ];
}
```

cc @NixOS/gnome @NixOS/pantheon

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321438
