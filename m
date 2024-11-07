From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seaweedfs: init
Date: Thu, 07 Nov 2024 07:06:24 +0000
Message-ID: <353890.c2461473353@nixpkgs.nixlore.dev>
In-Reply-To: <353890@nixpkgs.nixlore.dev>
References: <353890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353890#issuecomment-2461473353
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can test module with :
```
import ./default.nix {
  pkgs = import <nixpkgs> {};
  lib = import <nixpkgs/lib>;
}:

let
  pkgs = import <nixpkgs> {};
  lib = import <nixpkgs/lib>;
in
pkgs.nixosTest {
  name = "seaweedfs";

  nodes = {
    master = { config, pkgs, ... }: {
      imports = [ ./seaweedfs.nix ];
      services.seaweedfs = {
        master = {
          enable = true;
          ip = "192.168.1.1";
          ipBind = "0.0.0.0";
          port = 9333;
          peers = [ "192.168.1.1:9333" ];
        };
      };
      networking.firewall.allowedTCPPorts = [ 9333 19333 ];
    };

    volume = { config, pkgs, ... }: {
      imports = [ ./seaweedfs.nix ];
      services.seaweedfs = {
        volume = {
          enable = true;
          ip = "192.168.1.2";
          ipBind = "0.0.0.0";
          port = 8080;
          master = [ "192.168.1.1:9333" ];
        };
      };
      networking.firewall.allowedTCPPorts = [ 8080 18080 ];
    };

    filer = { config, pkgs, ... }: {
      imports = [ ./seaweedfs.nix ];
      services.seaweedfs = {
        filer = {
          enable = true;
          ip = "192.168.1.3";
          ipBind = "0.0.0.0";
          port = 8888;
          master = [ "192.168.1.1:9333" ];
          tomlConfig = ''
            [redis2]
            enabled = true
            address = "192.168.1.4:6379"
          '';
        };
      };
      networking.firewall.allowedTCPPorts = [ 8888 18888 ];
    };
  };

  testScript = ''
    start_all()

    # Wait for services to start
    master.wait_for_unit("seaweedfs-master.service")
    volume.wait_for_unit("seaweedfs-volume.service")
    filer.wait_for_unit("seaweedfs-filer.service")

    # Test master status
    master.wait_for_open_port(9333)
    master.succeed("curl -f http://localhost:9333/cluster/status")

    # Test volume status
    volume.wait_for_open_port(8080)
    volume.succeed("curl -f http://localhost:8080/status")

    # Test filer status
    filer.wait_for_open_port(8888)
    filer.succeed("curl -f http://localhost:8888/")

    # Test file operations
    with subtest("File operations"):
        filer.succeed(
            "echo 'test content' > /tmp/test.txt",
            "curl -F file=@/tmp/test.txt http://localhost:8888/",
            "curl -f http://localhost:8888/test.txt"
        )
  '';
}
```
