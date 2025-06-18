From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Wed, 18 Jun 2025 11:00:58 +0000
Message-ID: <347797.c2983732042@nixpkgs.nixlore.dev>
In-Reply-To: <347797@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#issuecomment-2983732042
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kamillaova The `startupConfig` option should be outside of `settings`, that's why it's erroring out for you:

```diff
    settings = {
      unix.cli-listen = "/run/vpp/cli.sock";

      plugins = {
        plugin.default.disable = true;
        plugin."dpdk_plugin.so".enable = true;
        plugin."linux_cp_plugin.so".enable = true;
        plugin."linux_nl_plugin.so".enable = true;
      };
-     startupConfig = ''
-       set int state vlan1 up
-       set int state vlan2 up
-       set int ip addr vlan1 fd01::1/64
-       set int ip addr vlan2 fd02::1/64
-     '';
    };
+   startupConfig = ''
+     set int state vlan1 up
+     set int state vlan2 up
+     set int ip addr vlan1 fd01::1/64
+     set int ip addr vlan2 fd02::1/64
+   '';
```
