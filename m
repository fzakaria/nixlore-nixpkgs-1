From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: services.netbox.plugins
Date: Tue, 23 Jan 2024 08:02:27 +0000
Message-ID: <261522.c1905485925@nixpkgs.nixlore.dev>
In-Reply-To: <261522@nixpkgs.nixlore.dev>
References: <261522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261522#issuecomment-1905485925
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! You're right that the documentation is lacking in that aspect. Currently, I don't think any NetBox plugins are packaged in nixpkgs, so this option is not really usable from a new user perspective. I might be interested in packaging the [interface-sync](https://github.com/drygdryg/netbox-plugin-interface-sync) and [ipcalculator](https://github.com/PieterL75/netbox_ipcalculator) plugin when I have time, so this might change.

To answer your question, to add a plugin you'd have to:

```nix
services.netbox = {
  # ...
  plugins = ps: with ps; [ netbox-plugin-interface-sync ];
  settings.PLUGINS = ["netbox_interface_sync"];
};
```

I think it's weird to have to specify both, so we might change it in the future.

If you want to package a NetBox plugin yourself, it should be the same as making a Python package. You can look at the [`buildPythonPackage` documentation](https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-function).
