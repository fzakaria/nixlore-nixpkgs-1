From: "Granddave" <Granddave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` (or `nixos-rebuild switch`) fails to start kanata when enabling `services.kanata` for the first time, a second run of `nixos-rebuild switch` succeeds
Date: Mon, 16 Dec 2024 17:07:24 +0000
Message-ID: <317282.c2546177752@nixpkgs.nixlore.dev>
In-Reply-To: <317282@nixpkgs.nixlore.dev>
References: <317282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317282#issuecomment-2546177752
X-GitHub-Login: Granddave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem with getting errors about `uinput` permissions.

My solution:

1.Enable uinput with `hardware.uinput.enable = true;`, add groups to user `extraGroups = [ "input" "uinput" ];`
2. `nixos-rebuild switch`
3. Reboot the system
4. Add Kanata config
5. `nixos-rebuild switch`

system details
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.64, NixOS, 24.11 (Vicuna), 24.11.711150.314e12ba369c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
