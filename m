From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: symlink derper to the out/bin path
Date: Wed, 16 Oct 2024 10:13:59 +0000
Message-ID: <348749.c2416356903@nixpkgs.nixlore.dev>
In-Reply-To: <348749@nixpkgs.nixlore.dev>
References: <348749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348749#issuecomment-2416356903
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Just so you know, you do not need to check the nixpkgs definitions to see this, all the information is there in search.nixos.org output.

![image](https://github.com/user-attachments/assets/2a501bc2-b8e4-4c0d-a0fd-de2bb9e2a640)

---

The tailscale packages for every other distro/package-manager I checked: Arch, Fedora, Homebrew do not include `derper` as standard, or even as a separate package.

> In general, you should not need to or want to run this code. The overwhelming majority of Tailscale users (both individuals and companies) do not.

[Tailscale - GitHub](https://github.com/tailscale/tailscale/tree/main/cmd/derper)

This is not a typical usecase, this is an advanced/exceptional usecase.
IMO it's not a deep ask for people with advanced/exceptional usecases to learn slightly more about nix to understand [multiple package outputs](https://ryantm.github.io/nixpkgs/stdenv/multiple-output/) and/or [overlays](https://ryantm.github.io/nixpkgs/using/overlays/) rather than shifting everything into the common path.
I am quite confident 99% of nixos `tailscale` installs do not need `derper`.
You can quite easily add an overlay to your system adding the `derper` output to `tailscale.meta.outputsToInstall`.

If you would like to ease the access to `derper` for the end user I would suggest making a nixos module for it (+ accompanying documentation because the `derper` README has a fair few critical requirements and is non-trivial to setup properly). It is a service and isn't intended to be installed globally as a utility but feel free add derper to the path if you want when it's module is enabled.
The README in the tailscale project also recommends running `derper` with `derpprobe` which should also not be included as-default with everyone's tailscale installs but something we can look to add to that separate derper output.
