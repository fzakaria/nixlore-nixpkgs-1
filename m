From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: add systemd slices for related services
Date: Wed, 02 Oct 2024 01:16:38 +0000
Message-ID: <279915.c2387451418@nixpkgs.nixlore.dev>
In-Reply-To: <279915@nixpkgs.nixlore.dev>
References: <279915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279915#issuecomment-2387451418
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way the module is arranged, adding something to `defaultServiceConfig` should propagate it across all of the module's units, but I could be wrong.

Here's where I think this behavior takes effect, but feel free to disagree:

* The `defaultServiceConfig` attrset is defined in a let/in block: https://github.com/tomodachi94/nixpkgs/blob/b8eaa7b34077326c435b5755ae2974b5fde48b1d/nixos/modules/services/misc/paperless.nix#L43
* And the merge operations added to all of the service definitions:
  * https://github.com/NixOS/nixpkgs/blob/b8eaa7b34077326c435b5755ae2974b5fde48b1d/nixos/modules/services/misc/paperless.nix#L256
  * https://github.com/NixOS/nixpkgs/blob/b8eaa7b34077326c435b5755ae2974b5fde48b1d/nixos/modules/services/misc/paperless.nix#L309
  * https://github.com/NixOS/nixpkgs/blob/b8eaa7b34077326c435b5755ae2974b5fde48b1d/nixos/modules/services/misc/paperless.nix#L327
  * https://github.com/NixOS/nixpkgs/blob/b8eaa7b34077326c435b5755ae2974b5fde48b1d/nixos/modules/services/misc/paperless.nix#L364
