From: "hansat299" <hansat299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: salt-api within salt
Date: Sun, 21 Apr 2024 16:41:41 +0000
Message-ID: <305786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305786
X-GitHub-Login: hansat299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**salt: adding salt-api service**

For using the application _salt_ a GUI will be beneficiary. A project SaltGUI, https://github.com/erwindon/SaltGUI, offers a GUI which uses _cherrypy_ to serve the html pages and the service _salt-api_ to get the data from salt.

![image](https://github.com/NixOS/nixpkgs/assets/76906602/731d0999-bb71-498e-9c9b-b4b98bddef85)

- Currently the _salt-api_ is part of _salt_, but there is no service definition in git:  nixos/modules/services/admin/salt. 
- Salt contains the jerrypy but I also added jerrypy as  package python311Packages.cherrypy to the configuration and define parameters for cherrypy in the configuration as well:

```
    rest_cherrypy = {
      port = "3333";
      host = "0.0.0.0";
      disable_ssl = true;
      app = "/srv/SaltGUI/saltgui/index.html";
      static = "/srv/SaltGUI/saltgui/static";
      static_path = "static";
```

Even if I start the _salt-ap_i on CLI it returns   
`[ERROR   ] Not loading 'salt.loaded.int.netapi.rest_cherrypy'. Error loading CherryPy: No module named 'cherrypy'
`

I propose that the maintainer setup  adds the service salt-api definition so that the rest_cherrypy works as expected with SaltGUI.


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.86, NixOS, 23.11 (Tapir), 23.11.6359.53a2c32bc66f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305786
