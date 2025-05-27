From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-console: crashes when maximizing
Date: Tue, 27 May 2025 23:59:00 +0000
Message-ID: <411554.c2914468860@nixpkgs.nixlore.dev>
In-Reply-To: <411554@nixpkgs.nixlore.dev>
References: <411554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411554#issuecomment-2914468860
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting.

I am unable to reproduce on either Wayland or XOrg session. Though I only tried on a fresh VM with nixos-unstable (62b852f6c6742134ade1abdd2a21685fd617a291).

Could you provide the stack trace?

1. Enable debug symbols with the following NixOS options:

	```nix
	environment.enableDebugInfo = true;
	services.nixseparatedebuginfod.enable = true;
	environment.systemPackages = [
	  (pkgs.gnome-console.overrideAttrs {
	    separateDebugInfo = true;
	  })
	];
	environment.gnome.excludePackages = [
      # So that overridden variant with debug symbols is installed instead. Or use overlay if you prefer.
	  pkgs.gnome-console
	];
	```
	
	(You will need to relog-in to have the [environment variable available](https://github.com/NixOS/nixpkgs/blob/47122434d6db05443944e7a4cebbb0a66818258a/nixos/modules/services/development/nixseparatedebuginfod.nix#L104).)

2. Run `coredumpctl gdb` (include process id if there were more crashes since, see `coredumpctl`)
3. Enter `bt` to get the backtrace.
