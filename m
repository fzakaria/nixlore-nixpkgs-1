From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms-agent: init, nixos/librenms-agent: init
Date: Thu, 10 Jul 2025 00:14:50 +0000
Message-ID: <421228.r3003429941@nixpkgs.nixlore.dev>
In-Reply-To: <421228@nixpkgs.nixlore.dev>
References: <421228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421228#pullrequestreview-3003429941
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skimming through the script it seems to require coreutils, gnused, and gnugrep. Please wrap it with those.

It also seems to make use of a bunch of optional tools:

```bash
$ grep "if type .* > /dev/null" result/bin/check_mk_agent -o
if type zfs > /dev/null
if type ethtool > /dev/null
if type ovs-appctl > /dev/null
if type ipmitool > /dev/null
if type cfggen > /dev/null
if type tw_cli > /dev/null
if type ntpq > /dev/null
if type chronyc > /dev/null
if type lpstat > /dev/null
if type cl_status > /dev/null
```

I don't know whether the systemd service gets access to the `environment.systemPackages` or not, either way a `services.librenms-agent.extraPackages` option would allow the user to configure what packages they need without clobbering the normal PATH. Those packages could then be added to the path of the systemd service.

Please also add a note to the `ipAddressAllow` option about how the default was explicitly ommited and why, in case a drive-by contributor decides to add one without knowing the context.
