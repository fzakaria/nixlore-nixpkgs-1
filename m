From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-initrd: add missing kmod-blacklist src
Date: Thu, 17 Oct 2024 09:03:47 +0000
Message-ID: <348505.c2418973512@nixpkgs.nixlore.dev>
In-Reply-To: <348505@nixpkgs.nixlore.dev>
References: <348505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348505#issuecomment-2418973512
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **chatgpt:** This command is reading the entire content of the source file (`$src`), searching for text that starts with `## file: iwlwifi.conf`, followed by any characters (across multiple lines), and ending with `##`. It then replaces that entire section with just `##`. The processed content is written to a new file (`$out`). 

I'd guess the initial intention was to remove the section of  `## file: iwlwifi.conf` up to the next `## file: ...`, which does nothing right now because there is no other section after.

As it is currently doing nothing, we should be fine with removing it. Not sure we still want to remove the section, I don't think the referenced paths are available:

```
# /etc/modprobe.d/iwlwifi.conf
# iwlwifi will dyamically load either iwldvm or iwlmvm depending on the
# microcode file installed on the system.  When removing iwlwifi, first
# remove the iwl?vm module and then iwlwifi.
remove iwlwifi \
(/run/booted-system/sw/bin/lsmod | /run/booted-system/sw/bin/grep -o -e ^iwlmvm -e ^iwldvm -e ^iwlwifi | /run/booted-system/sw/bin/xargs /run/booted-system/sw/bin/rmmod) \
&& /run/booted-system/sw/bin/modprobe -r mac80211
```
