From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: question about kanata systemd service (how to reference a file in $HOME)
Date: Mon, 01 Jan 2024 20:49:43 +0000
Message-ID: <278135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278135
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've successfully setup kanata but it was not easy, mostly because this was my first time using this kind of software.



I thought it would help to reference an external kanata configuration, such that I can just send a reload signal to kanata instead of having the slow `nixos-rebuild switch`
```
 services.kanata =  {
  enable = true;
  keyboards =  {
	main = {
	 devices = [ "/dev/input/by-path/platform-toto-serio-0-event-kbd" ];
     config = ''
        (include /home/teto/config/kanata/main.kbd)
        '';
```

this fails because the systemd service is highly-secure (kudos to maintainers)
https://github.com/NixOS/nixpkgs/blob/fb5f998b0cb57f1d64b12b2b1f5457136bc26538/nixos/modules/services/hardware/kanata.nix#L122 

I wonder what are the implications of allowing the service to read files in my $HOME ? seems like I had to remove
 `UMask = "0077"; ProtectHome = true;` to make it work. kanata is by default compiled without "cmd" so it should not be able to run a command.
It looks ok to me ? I am not asking for nixpkgs to support this necessarily, I could override the service settings with mkForce but I wonder if it puts me at some crazy risk ? I suppose  /home/teto/config/kanata/main.kbd is not going to be changed.

@jian-lin


on nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278135
