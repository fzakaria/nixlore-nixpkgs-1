From: "obivatelj-afk" <obivatelj-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slimserver is not starting
Date: Sat, 04 Nov 2023 17:04:14 +0000
Message-ID: <265488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265488
X-GitHub-Login: obivatelj-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Slimserver does not start, after installation. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Installing slimserver. Configuration.nix got relevant lines:
```
...
services.slimserver.enable = true;   
...
...
environment.systemPackages = with pkgs; [  
...
...
slimserver
...
];
```

Installation with
```
 sudo nixos-rebuild --upgrade-all switch --flake .#myhost
```

2. Output of systemd:
```
➜ systemctl status slimserver
○ slimserver.service - Slim Server for Logitech Squeezebox Players
     Loaded: loaded (/etc/systemd/system/slimserver.service; enabled; preset: enabled)
     Active: inactive (dead) since Sat 2023-11-04 17:19:28 CET; 25min ago
   Duration: 77ms
    Process: 212749 ExecStart=/nix/store/jy1drh678haayj9hi772nb1nrb1l9fdh-perl5.38.0-slimserver-8.3.1/slimserver.pl --logdir /var/lib/slimserver/logs --prefsdir /var/lib/slimserver/prefs --cachedir /var/lib/slimserver/cache --noimage --novideo (code=exited, status=0/SUCCESS)
   Main PID: 212749 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
        CPU: 76ms

Nov 04 17:19:28 sinclair slimserver.pl[212749]: If you're running some unsupported Linux/Unix platform, please use the buildme.sh
Nov 04 17:19:28 sinclair slimserver.pl[212749]: script located here:
Nov 04 17:19:28 sinclair slimserver.pl[212749]: https://github.com/Logitech/slimserver-vendor/tree/public/8.3/CPAN
Nov 04 17:19:28 sinclair slimserver.pl[212749]: If 8.3 is outdated by the time you read this, Replace "8.3" with the major version
Nov 04 17:19:28 sinclair slimserver.pl[212749]: You should never need to do this if you're on Windows or Mac OSX. If the installers
Nov 04 17:19:28 sinclair slimserver.pl[212749]: don't work for you, ask for help and/or report a bug.
Nov 04 17:19:28 sinclair slimserver.pl[212749]: *******
Nov 04 17:19:28 sinclair slimserver.pl[212749]:                         
Nov 04 17:19:28 sinclair slimserver.pl[212749]: Exiting..
Nov 04 17:19:28 sinclair systemd[1]: slimserver.service: Deactivated successfully.
```
3. When starting command in shell, following output, no matter what options are given to slimserver.pl:
``` ~/flake 
➜ /nix/store/jy1drh678haayj9hi772nb1nrb1l9fdh-perl5.38.0-slimserver-8.3.1/slimserver.pl
The following modules failed to load: DBI EV XML::Parser::Expat HTML::Parser JSON::XS Digest::SHA1 YAML::XS Sub::Name


This is perl 5, version 38, subversion 0 (v5.38.0) built for x86_64-linux-thread-multi

Copyright 1987-2023, Larry Wall

Perl may be copied only under the terms of either the Artistic License or the
GNU General Public License, which may be found in the Perl 5 source kit.

Complete documentation for Perl, including FAQ lists, should be found on
this system using "man perl" or "perldoc perl".  If you have access to the
Internet, point your browser at https://www.perl.org/, the Perl Home Page.


*******

NOTE:

If you're running some unsupported Linux/Unix platform, please use the buildme.sh
script located here:

https://github.com/Logitech/slimserver-vendor/tree/public/8.3/CPAN

If 8.3 is outdated by the time you read this, Replace "8.3" with the major version
You should never need to do this if you're on Windows or Mac OSX. If the installers
don't work for you, ask for help and/or report a bug.

*******


Exiting..
```



### Expected behavior
Server Application should start.

### Additional Info
Using flakes, home-manager, following unstable

### Notify maintainers

@jecaro @adamcstephens

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
➜ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/l20acklwzc2ppm9qpx7p5xldqwv98a19-nix-info
copying path '/nix/store/l20acklwzc2ppm9qpx7p5xldqwv98a19-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.11 (Tapir), 23.11.20231102.fa804ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos-22.11"`
 - channels(thomash): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265488
