From: "Oscariremma" <Oscariremma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Mon, 10 Aug 2026 09:38:51 +0000
Message-ID: <399463.c5238472424@nixpkgs.nixlore.dev>
In-Reply-To: <399463@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#issuecomment-5238472424
X-GitHub-Login: Oscariremma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi and thanks for all of your great work!

I have been running a modified variant of the original ZIB implementation on my personal servers for a while now which is working great.
The main thing I have changed is to add support for [async plugins](https://docs.checkmk.com/latest/en/agent_linux.html#async_plugins) which is quite useful for slow plugins with data that rarely/slowly changes.

In principal using async plugins is extremely easy as it only involves putting the plugin one layer deeper under a subfolder of the `plugins` directory who's name specifies the interval in seconds that the plugin should run (like `plugins/<interval>/myPlugin`).

My solution to this was to create a helper that supports plugins ether just being normal packages (same as the current implementation) or a wrapper struct where one can specify an interval as well like this:
```nix
{
  package = smartPosixPlugin;
  interval = 300;
}
```
Which is then processed by this helper that links the plugins:
```nix
# Helper to symlink plugins to correct interval directory
linkPluginsWithInterval = plugins: out: ''
  ${lib.concatStringsSep "\n" (
    lib.imap1 (
      i: p:
      let
        # If it's an attrset with 'package', use that. Otherwise, assume it's the package itself.
        pkg = if lib.isAttrs p && p ? package then p.package else p;
        interval = if lib.isAttrs p && p ? interval then toString p.interval else "0";
      in
      ''
        if [ "${interval}" -gt 0 ]; then
          mkdir -p "${out}/plugins/${interval}"
          ln -s ${lib.attrsets.getBin pkg}/{*,bin/*} "${out}/plugins/${interval}/"
        else
          ln -s ${lib.attrsets.getBin pkg}/{*,bin/*} "${out}/plugins/"
        fi
      ''
    ) plugins
  )}
'';
```
This is probably not the optimal way of doing this or if support for async plugins is even something that would be interesting to support in this initial PR but I thought I would bring it up at least!
