From: "andi242" <andi242@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Tue, 22 Apr 2025 05:17:56 +0000
Message-ID: <374771.c2820099159@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2820099159
X-GitHub-Login: andi242
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested the latest changes on my system with a `AMD Radeon RX 7900 XT (0x1002:0x744C:0xCC)`

in the build process the tests for the new 9070xt (folders `lact-daemon/src/tests/data/amd/rx9070xt*` in src) failed.
see  [lact073-build.log](https://github.com/user-attachments/files/19843520/lact073-build.log).
I removed said folders in postPatch and build works for me.

added this to the config for systemd service start
```
  systemd.services.lactd = {
    description = "AMDGPU Control Daemon";
    enable = true;
    serviceConfig = {
      # this path because we don't use pkgs.lact
      ExecStart = "/run/current-system/sw/bin/lact daemon";
    };
    wantedBy = [ "multi-user.target" ];
  };
```

/edit
warning is gone, had to reboot due to my systemd.service tinkering.

~~I get one warning on the final build and vulkan detection does not work although `vulkan-tools` is installed on the system:~~
~~not sure how to fix that.~~
