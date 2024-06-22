From: "bahmrockk" <bahmrockk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Settings/layout is re-ordered when building which causes the frontend to behave different than expected.
Date: Sat, 22 Jun 2024 17:21:38 +0000
Message-ID: <321803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321803
X-GitHub-Login: bahmrockk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When translating the nix config to yaml the order of the layout-block within settings get destroyed. This is expected nix-behavior - but according to the homepage dashboard documentation ( https://gethomepage.dev/latest/configs/settings/ ) the order here is critical for the display order of items.
I'm aware that this is expected from the default nix-to-yaml mechanics but I have no idea how I could address this in homepages context to still maintain a custom layout.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a new settings-block with a layouts-part:  
```    settings = {
      color = "slate";
      theme = "dark"; 
      layout = 
      {
          Media = {};
          Organization = {};
          Printers = {};
          Administration = {
            initiallyCollapsed = "true";
          };
          "Web Tools" = {};
          "AI Tools" = {};
        };
    };
```

3. Observe that the generated file in /etc/hompage-dashboard/settings.yaml looks like this: 
```color: slate
layout:
  AI Tools: {}
  Administration:
    initiallyCollapsed: 'true'
  Media: {}
  Organization: {}
  Printers: {}
  Stock Stuff: {}
  Web Tools: {}
theme: dark
```


### Expected behavior
The layout-block needs to be able to follow a given order as this defines the order in which items are presented within the dashboard itself.
Perhaps this can't be done but I wanted at least to raise the awareness :-)

### Notify maintainers
@jnsgruk ping and thanks for the work! 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

``` - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.11 (Vicuna), 24.11pre641786.d603719ec6e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"agenix, home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321803
