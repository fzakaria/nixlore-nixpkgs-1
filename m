From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a `meta.instructions` field
Date: Mon, 13 Nov 2023 20:00:17 +0000
Message-ID: <267284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267284
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Right now (as far as I know), there is no way to properly document the instructions to follow in order to get started with a package. These instructions might be arbitrary, but the main application I have in mind concern stuff to add in `configuration.nix` (or equivalent command for non-NixOs devices) to allow the program to run smoothly, or the instructions to follow to get started (for instance, if you install a driver, you might need to start a program to get the driver running).

# Level 1

The simpler thing to implement could be to add a field `meta.instructions` containing arbitrary instructions. For instance when installing a driver, one often needs to also add the package to `services.udev.packages` so that udev is properly configured. So I would love to document a driver using something like:
```
meta: {
  instructions: "To properly run this driver, make sure to either run it as root, or, better, if you run NixOs, properly configure udev by adding in your `configuration.nix` a line `services.udev.packages = [ thisDriver ]`.  If you do not run NixOs, then please do FOO. Then, you can start the driver by starting the program `vktablet` either in command-line or by clicking the corresponding icon in your launcher.";
}
```

This information should be displayed when installing a program for the first time, and this `instructions` message should also be displayed in https://search.nixos.org.

# Level 2

Then, it could also be nice to add more computer-parsable fields (but this needs more time to think about what is needed and what is not), to help the system to automatically flag a warning message if the user improperly configured a program. For instance, it could be interesting to add a field like:
```
meta.should-be-in-udev: [ self ];
```
in order to print a warning message if the program is installed without being added in `udev`. One could also add some fields pointing to the nix documentation, like:

```
meta: {
  nixpkgs-documentation: [
    "https://nixos.org/manual/nixpkgs/stable/#nextcloud"
    "https://nixos.wiki/wiki/Nextcloud"
   ];
}
```
to help the user getting started, or possibly add some instructions to say that the program should be used inside a module:
```
meta: {
  should-be-installed-via-module: [ my-module ]; # prints a warning at install time if the package is installed while the corresponding modules are not configured
   minimal-module-configuration: {
    service.my-module = {
      enable = true;
    };
  };
}
```

While the exact set of meta-attribute to provide might require a bit of time to choose appropriately, should we agree that `instructions` could be used for generic human-readable instructions, and start to print them at install time and in search.nixos.org/?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267284
