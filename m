From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New switch-to-configuration implementation not consistent with perl implementation for failed units
Date: Thu, 16 May 2024 20:53:24 +0000
Message-ID: <312297.c2116157992@nixpkgs.nixlore.dev>
In-Reply-To: <312297@nixpkgs.nixlore.dev>
References: <312297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312297#issuecomment-2116157992
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So one thing I did notice while implementing the rust switch-to-configuration is that the ability for the perl switch-to-configuration to report failed units is flawed. It is flawed in the sense that it only checks for units that have failed from the time that the script started/restarted/reloaded units, to the time it queries systemd for failed units. This means that if a unit fails further down the line, even if just a duration after the query, then the failure will not be reported. I left a note about this [here](https://github.com/nixos/nixpkgs/blob/80df000f0bcabfc023278d6e91a1ea8fc8259241/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs#L1807). I am interested to know, is the current behavior actually preferred? The fact of there being a failed unit and going unnoticed seems tough.
