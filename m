From: "coffeeispower" <coffeeispower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [RFC] add support for installing a system with a flake directly in calamares
Date: Thu, 11 Jan 2024 14:49:25 +0000
Message-ID: <280293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280293
X-GitHub-Login: coffeeispower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Why?
NixOS as a easy to reproduce system, should be able to install the system with the configuration the user wants directly in the installer, allowing the user to specify a directory in the system or a GitHub repository with a nix flake or `configuration.nix` file and it uses the configuration without having to reboot into the system with a default configuration, installing git, cloning the repository and applying the configuration.

It would not be just more user friendly but would also make it easier and less error prone to replicate configurations across various machines (for example, in a school computer lab).

# Things to be considered

There are some things that need to be decided:
  - `hardware-configuration.nix`, needs to be generated in order for the system to boot properly. My proposed solution is to allow the user to provide a path to where it should drop the file in the repository.
- where to put the cloned repository?
  - Do we put on the users home directory?
  - Maybe we can ask the user where to put it?

-------
If you like this idea I might submit some patches so let me know!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280293
