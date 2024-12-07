From: "olafkfreund" <olafkfreund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: fix alias neovim is still in node-packages.nix
Date: Sat, 07 Dec 2024 09:25:49 +0000
Message-ID: <357119.c2525048334@nixpkgs.nixlore.dev>
In-Reply-To: <357119@nixpkgs.nixlore.dev>
References: <357119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357119#issuecomment-2525048334
X-GitHub-Login: olafkfreund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I have the same problem in 24.11 stable as well:
```
1 Errors: 
┃ error:
┃        … while calling the 'head' builtin
┃          at /nix/store/5wvrlpfrwlmg24ywkybvidyzcvki6bwx-source/lib/attrsets.nix:1574:11:
┃          1573|         || pred here (elemAt values 1) (head values) then
┃          1574|           head values
┃              |           ^
┃          1575|         else
┃ 
┃        … while evaluating the attribute 'value'
┃          at /nix/store/5wvrlpfrwlmg24ywkybvidyzcvki6bwx-source/lib/modules.nix:816:9:
┃           815|     in warnDeprecation opt //
┃           816|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
┃              |         ^
┃           817|         inherit (res.defsFinal') highestPrio;
┃ 
┃        … while evaluating the option `system.build.toplevel':
┃ 
┃        … while evaluating definitions from `/nix/store/5wvrlpfrwlmg24ywkybvidyzcvki6bwx-source/nixos/modules/system/activation/top-level.nix':
┃ 
┃        … while evaluating the option `warnings':
┃ 
┃        … while evaluating definitions from `/nix/store/5wvrlpfrwlmg24ywkybvidyzcvki6bwx-source/nixos/modules/system/boot/systemd.nix':
┃ 
┃        … while evaluating the option `systemd.services.home-manager-olafkfreund.serviceConfig':
┃ 
┃        … while evaluating definitions from `/nix/store/5wvrlpfrwlmg24ywkybvidyzcvki6bwx-source/flake.nix':
┃ 
┃        … while evaluating the option `home-manager.users.olafkfreund.home.file."/home/olafkfreund/.config/fontconfig/conf.d/10-hm-fonts.conf".source':
┃ 
┃        … while evaluating definitions from `/nix/store/d5slvaasbp0j45yix38rn61y13zfzmi2-source/modules/files.nix':
┃ 
┃        … while evaluating the option `home-manager.users.olafkfreund.home.file."/home/olafkfreund/.config/fontconfig/conf.d/10-hm-fonts.conf".text':
┃ 
┃        … while evaluating definitions from `/nix/store/d5slvaasbp0j45yix38rn61y13zfzmi2-source/modules/misc/xdg.nix':
┃ 
┃        … while evaluating the option `home-manager.users.olafkfreund.xdg.configFile."fontconfig/conf.d/10-hm-fonts.conf".text':
┃ 
┃        … while evaluating definitions from `/nix/store/d5slvaasbp0j45yix38rn61y13zfzmi2-source/modules/misc/fontconfig.nix':
┃ 
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃ 
┃        error: Alias neovim is still in node-packages.nix
┣━━━                                                             
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 09:23:01 after 24s
Error: 
   0: Command exited with status Exited(1)
```
