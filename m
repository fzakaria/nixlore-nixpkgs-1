From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ferdium: Autostarts even though not part of active system generation
Date: Sun, 27 Apr 2025 15:58:43 +0000
Message-ID: <402309.c2833524438@nixpkgs.nixlore.dev>
In-Reply-To: <402309@nixpkgs.nixlore.dev>
References: <402309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402309#issuecomment-2833524438
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### More additional Context

_(Can't add this in the issue body above; GitHub seems to have technical difficulties.)_

Available generations:

`nixos-rebuild list-generations` (click to expand)
```console
$ nixos-rebuild list-generations
Generation  Build-date           NixOS version           Kernel   Configuration Revision  Specialisation
14 current  2025-04-27 03:22:20  25.05.20250423.d916277  6.12.24                          *
13          2025-04-27 03:15:17  25.05.20250423.d916277  6.12.24                          *
12          2025-04-27 02:31:21  25.05.20250423.d916277  6.12.24                          *
11          2025-04-27 02:02:16  25.05.20250423.d916277  6.12.24                          *
10          2025-04-27 01:41:14  25.05.20250423.d916277  6.12.24                          *
9           2025-04-26 01:30:26  25.05.20250423.d916277  6.12.24                          *
8           2025-04-26 01:22:01  25.05.20250423.d916277  6.12.24                          *
7           2025-04-25 21:33:50  25.05.20250423.d916277  6.12.24                          *
6           2025-04-25 00:35:45  25.05.20250423.d916277  6.12.24                          *
5           2025-04-24 23:51:12  25.05.20250423.d916277  6.12.24                          *
4           2025-04-23 08:28:15  25.05.20250423.d916277  6.12.24                          *
3           2025-04-22 23:22:47  25.05.20250405.1fc1117  6.12.21                          *
2           2025-04-19 00:32:59  25.05.20250405.1fc1117  6.12.21                          *
1           2025-04-16 22:14:36  25.05.20250405.1fc1117  6.12.21                          *
```
Ferdium doesn't seem to be part of any profile anymore (no `/nix/var/nix/profiles/system-N-link` is listed).

`sudo nix-store --query --roots` (click to expand)
```console
sudo nix-store --query --roots /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2788/fd/24 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2784/fd/3 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2366/fd/60 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/98263/environ -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2784/maps -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2815/fd/9 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2366/fd/48 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/98265/environ -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2366/fd/50 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2788/fd/16 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2366/fd/49 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2366/fd/4 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2815/exe -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2496/fd/9 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2494/maps -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2788/fd/13 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2496/fd/6 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2500/fd/6 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2366/fd/34 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2815/maps -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2500/fd/9 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2496/fd/10 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2788/fd/15 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2788/exe -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2788/fd/17 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2784/fd/4 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2494/fd/10 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2494/fd/6 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2784/fd/8 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2494/exe -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2496/maps -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2494/fd/9 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2366/fd/47 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2815/fd/8 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2788/maps -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2784/fd/7 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2496/fd/7 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2788/fd/103 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2500/fd/10 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2784/fd/9 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2784/fd/103 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2815/fd/10 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2500/fd/8 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2366/exe -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2496/exe -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2815/fd/6 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2500/maps -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2366/maps -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2784/exe -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2500/fd/7 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2494/fd/7 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2788/fd/14 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2815/fd/7 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2496/fd/5 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2496/fd/8 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2500/exe -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2366/fd/3 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2494/fd/8 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2494/fd/5 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2500/fd/5 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
/proc/2815/fd/5 -> /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
```
