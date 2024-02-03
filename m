From: "Arthedian" <Arthedian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot allow TUN for docker containers
Date: Sat, 03 Feb 2024 13:18:14 +0000
Message-ID: <286060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286060
X-GitHub-Login: Arthedian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have installed a transmission with openvpn in docker. The log of the service is writing this error "mknod: /dev/net/tun: Operation not permitted".I can't allow TUN for docker

### Steps To Reproduce

```
{ config, pkgs, ... }:

{
  virtualisation.oci-containers.containers.transmission = {
    image = "haugene/transmission-openvpn:5.3.1";
    ports = [ 
      "9091:9091"
    ];
        extraOptions = [
        "--cap-add=net_admin"
        "--device=/dev/net/tun"
        "--network=bridge"
    ];
    environment = {
      OPENVPN_PROVIDER="XXXX";
      OPENVPN_CONFIG="XXX";
      OPENVPN_USERNAME="XXXXX";
      OPENVPN_PASSWORD="tXXXX";
      WEBPROXY_ENABLED="false";
      LOCAL_NETWORK="192.168.0.0/16";
      TRANSMISSION_WEB_UI="flood-for-transmission";
    };
    volumes = [
      "/X:/data"
      "/X:/config"
      "/etc/localtime:/etc/localtime:ro"
    ];
  };
}

```

### Expected behavior
Run without problem

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286060
