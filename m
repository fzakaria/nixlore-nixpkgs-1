From: "stanleyj-edsn" <stanleyj-edsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dita-ot: allow install plugins
Date: Wed, 23 Oct 2024 09:32:32 +0000
Message-ID: <350678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350678
X-GitHub-Login: stanleyj-edsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The dita-ot package has a built-in feature to install plugins, as described in the [official documentation](https://www.dita-ot.org/dev/topics/plugins-installing.html). However, on NixOS, this feature does not work as expected. When attempting to install a plugin, dita-ot tries to write directly to the Nix store, which is not allowed.

### Steps To Reproduce

1. Open a shell with the dita-ot Nix package installed.
2. Run the command `dita install org.dita.docbook`.
3. Observe the error message indicating that a directory in the Nix store cannot be created.

### Possible solutions

There are two potential approaches to resolving this issue:

#### Imperative approach

* If dita-ot supports multiple plugin directories, configure it to install plugins to a user-writable directory instead of the Nix store.
* Add the user-writable plugin directory to the dita-ot plugin path.

#### Declarative approach

* Introduce a NixOS option to install dita-ot with additional plugins. This could be an array of plugin IDs, zip files, or other installation sources.
* During the Nix configuration build process, install the specified plugins into the Nix Store alongside the dita-ot package.


Notification of maintainer: @rrcomtech

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350678
