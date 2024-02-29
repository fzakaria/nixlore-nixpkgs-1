From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Thu, 29 Feb 2024 08:47:31 +0000
Message-ID: <292115.c1970673282@nixpkgs.nixlore.dev>
In-Reply-To: <292115@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#issuecomment-1970673282
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a bit of testing I've done and from what I can tell based on https://gitlab.freedesktop.org/pipewire/wireplumber/-/blob/0.4/src/config, the top-level, non-lua `.conf` files for single-instance / multi-instance mode can't have fragments merged into them from the respective `.conf.d` in 0.4. Just copying the default contents and append some attributes (even if they are then duplicated in the file) works though. From how wireplumber behaved when I tested this (with the `context.properties` > `log.level` attribute) it seems that the latest definition of an attribute is what is used. Since you have to redefine top-level attributes though, you'll inadvertently unset some defaults if you don't copy those defaults over, even if you only want to specify one sub-attribute. So while people will be able to add config lines to `.conf` files, they will likely have to copy over some defaults as far as I can tell right now.

From a cursory search it also seems that nixpkgs doesn't currently (explicitly) support the multi-instance mode of wireplumber, right? I've added options for the config files relevant for that as well, just in case linking to the appropriate documentation. If you think it'd be less confusing to just not have those options, please do tell.
