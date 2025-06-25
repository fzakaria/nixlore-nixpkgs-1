From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: create lpadmin group and add it SystemGroups
Date: Wed, 25 Jun 2025 08:57:12 +0000
Message-ID: <419233.rc2166196266@nixpkgs.nixlore.dev>
In-Reply-To: <419233.rc2163814218@nixpkgs.nixlore.dev>
References: <419233@nixpkgs.nixlore.dev> <419233.rc2163814218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419233#discussion_r2166196266
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -71,7 +71,7 @@ let
>      };
>  
>    cupsFilesFile = writeConf "cups-files.conf" ''
> -    SystemGroup root wheel
> +    SystemGroup root wheel ${lib.optionalString (cfg.extraSystemGroup != null) cfg.extraSystemGroup}

> What do you think?

Mixed feelings.

On the one hand, I agree with referencing values in Nix, to get eval error instead of runtime error when there's a typo, but what should the name of that (read-only?) option be? `(extra)systemGroup` sound too generic and powerful (it's not "root" or "wheel" we're talking about) and `lpadminGroup` is very specific. (Namespacing might of course affect how the option reads.) If anything, I'm leaning towards the latter.

I don't think we have many NixOS options for common groups, do we? Here are some groups I have configured in my system, through literal strings: audio, cdrom, dialout, docker, libvirtd, scanner, vboxusers, wheel, wireshark. (Are there NixOS options for any of them?)

Btw, I just realized that even if we don't have a NixOS option for the group name, group existence can still be checked at eval time. (Possibly with an opt-out/in mechanism to handle LDAP setups et.al.)
