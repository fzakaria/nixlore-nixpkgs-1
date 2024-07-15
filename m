From: "fherking" <fherking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vmware workstation's machines doesn use all memory for vms recurring to swap
Date: Mon, 15 Jul 2024 20:40:52 +0000
Message-ID: <327472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327472
X-GitHub-Login: fherking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when installing workstation vía virtualisation.vmware.host.enable =true;
virtual machines doesn use all memory asigned.

### Steps To Reproduce
Steps to reproduce the behavior:
enable virtualisation.vmware.host.enable =true;
2. create and run machine via vmrun (with 4 gb dedicated to vm)
3. htop doesnt reflect memory usage

#### Solution
I found this solution that works:
adding this line in configuration.nix
virtualisation.vmware.host.extraConfig = ''
	prefvmx.minVmMemPct = "100"
	'';
allows all vms to get desired memory 

I am asking to implement this line in default configuration of vmware  in /etc/vmware/config so it doesnt need to be added manually because i think default configuration is not correct.

thanks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327472
