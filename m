From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nexusmods-app doesn't create .desktop file
Date: Fri, 29 Nov 2024 10:09:18 +0000
Message-ID: <359833.c2507485213@nixpkgs.nixlore.dev>
In-Reply-To: <359833@nixpkgs.nixlore.dev>
References: <359833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359833#issuecomment-2507485213
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just double checked by installing into my nixos config and I'm unable to reproduce the issue on my end.

Details

If I add `environment.systemPackages = [ pkgs.nexusmods-app ]` to my nixos config and run `nixos-rebuild switch`, the desktop entry shows up and correctly launches the program.

It can be found in current-system:
```sh
$ realpath /var/run/current-system/sw/share/applications/com.nexusmods.app.desktop
/nix/store/7ccpwslwpnig1gfz99mbsq946bzb9vi9-nexusmods-app-0.6.3/share/applications/com.nexusmods.app.desktop
```
> host os: `Linux 6.6.52, NixOS, 24.11 (Vicuna), 24.11.20240926.1925c60`

Your nixos version seems a little old (`20240926`, so 26th of September), for reference mine is `25.05.20241119.23e89b7` (19th of November).

Does updating your flake lock and/or channels resolve the issue?
