From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_openssh:_`ssh-keygen`=E2=80=99s_man_page_says_=E2=80=9Cline?= =?utf-8?q?s_Ns_=3D_Ns_number=E2=80=9D_instead_of_=E2=80=9Clines=3Dnumber?= =?utf-8?q?=E2=80=9D?=
Date: Fri, 20 Jun 2025 18:56:25 +0000
Message-ID: <418140.c2992544354@nixpkgs.nixlore.dev>
In-Reply-To: <418140@nixpkgs.nixlore.dev>
References: <418140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418140#issuecomment-2992544354
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking into why this is happening a bit more, the root cause seems to be this script:
> 
> https://github.com/openssh/openssh-portable/blob/master/mdoc2man.awk
> 
> This script is not run if the mantype is `doc` but is if it's `man`.
> 
> By coincidence, [@raboof](https://github.com/raboof) seems to have recently touched this script upstream

😄 👋 

> but I don't think that caused it, since the weird `Ns` and other control code behavior can be dated back to 2007-era nixpkgs.
> 
> [@raboof](https://github.com/raboof) does the fix mentioned above improve the formatting at all for you?

changing `--with-mantype` to `doc` (which seems to have moved to `pkgs/tools/networking/openssh/common.nix`) indeed fixes the ssh-keygen manpage for me, and the `ssh` manpage also looks intact. The line-breaking behaviour seems to be different, tbh I liked the `mantype=man` line breaking better:

mantype=man:

```
SYNOPSIS
       ssh   [-46AaCfGgKkMNnqsTtVvXxYy]   [-B   bind_interface]   [-b
       bind_address] [-c cipher_spec]  [-D[bind_address  :]port]  [-E
       log_file]  [-e  escape_char]  [-F  configfile] [-I pkcs11] [-i
       identity_file] [-J destination] [-L address]  [-l  login_name]
       [-m  mac_spec] [-O ctl_cmd] [-o option] [-P tag] [-p port] [-R
       address] [-S ctl_path]  [-W  host  :port]  [-w  local_tun[:re‐
       mote_tun]] destination [command [argument...]]
       ssh [-Q query_option]
```

mantype=doc:

```
SYNOPSIS
       ssh     [-46AaCfGgKkMNnqsTtVvXxYy]     [-B     bind_interface]
           [-b         bind_address]         [-c         cipher_spec]
           [-D  [bind_address:]port]  [-E  log_file] [-e escape_char]
           [-F   configfile]   [-I   pkcs11]    [-i    identity_file]
           [-J    destination]    [-L    address]   [-l   login_name]
           [-m mac_spec] [-O ctl_cmd] [-o option] [-P tag] [-p  port]
           [-R     address]     [-S    ctl_path]    [-W    host:port]
           [-w          local_tun[:remote_tun]]           destination
           [command [argument ...]]
```

... but that might be a matter of taste.
