From: "Lyamc" <Lyamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hickory-dns failing due to missing config options and defaults
Date: Sat, 07 Dec 2024 18:08:44 +0000
Message-ID: <362891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362891
X-GitHub-Login: Lyamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

There's a number of options that are missing in nixos/modules/services/networking/hickory-dns.nix that causes the package to build, and defaults missing that cause the service to fail to start if using a default configuration, and it is not so straight-forward to create the files in the default locations.

```
       error: The option `services.hickory-dns.settings.zones."[definition 1-entry 6]".stores' does not exist. Definition values:
       - In `/etc/nixos/configuration.nix':
           {
             name_servers = [
               {
                 protocol = "udp";
                 socket_addr = "1.1.1.1:53";
           ...
```

## Steps To Reproduce

Steps to reproduce the behavior:

1. Try to enable the service along with the default zones. 
2. Try to use the zone.store option such as outlined under Additional Context

## Expected behavior

1. Enabling the service along with references to default zone files should result in the service successfully starting
2. Using options that hickory-dns supports should not cause build failure

## Additional context

1. Zone definition files
There's no way to configure the files for /var/lib/hickory-dns, and they aren't auto-created either.

A workaround is to change the default directory to etc and then configure the zones under environment.etc. Since the zone definitions are how this works, either there needs to be a way to configure the zone definitions from configuration.nix, or the default location for zones should change to /etc/hickory-dns

2. Options that are used in the examples should be added to `hickory-dns.nix`
https://github.com/hickory-dns/hickory-dns/blob/main/tests/test-data/test_configs/consulting_blocklist.toml
https://github.com/hickory-dns/hickory-dns/blob/main/tests/test-data/test_configs/chained_blocklist.toml
https://github.com/hickory-dns/hickory-dns/blob/main/tests/test-data/test_configs/example_forwarder.toml
https://github.com/hickory-dns/hickory-dns/blob/main/tests/test-data/test_configs/example_recursor.toml

3. There should probably be some method of generating keys but that's a different issue.

## Metadata

Not necessary

## Notify maintainers

@uninsane 

---

Note for maintainers: Please tag this issue in your PR.


---

```
services.hickory-dns = {
  enable = true;
  settings = {
    directory = "/etc/hickory-dns";
    zones = [
      {
        zone = "localhost";
        zone_type = "Primary";
        file = "default/localhost.zone";
      }
      {
        zone = "0.0.127.in-addr.arpa";
        zone_type = "Primary";
        file = "default/127.0.0.1.zone";
      }
      {
        zone = "0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa";
        zone_type = "Primary";
        file = "default/ipv6_1.zone";
      }
      {
        zone = "255.in-addr.arpa";
        zone_type = "Primary";
        file = "default/255.zone";
      }
      {
        zone = "0.in-addr.arpa";
        zone_type = "Primary";
        file = "default/0.zone";
      }
      {
        zone = ".";
        zone_type = "Forward";
        stores = {
          type = "forward";
          name_servers = [
            {
              socket_addr = "1.1.1.1:53";
              protocol = "udp";
              trust_negative_responses = false;
            }
            {
              socket_addr = "1.1.1.1:53";
              protocol = "tcp";
              trust_negative_responses = false;
            }
          ];
        };
      }
      {
        zone = "example.com";
        zone_type = "Primary";
        file = "example.com.zone";
        #allow_update = true;
      }
    ];
  };
};


  environment.etc = {

    "hickory-dns/example.com.zone".text = ''
      $TTL 86400
      @   IN  SOA ns1.example.com. admin.example.com. (
              2024120501 ; Serial
              3600       ; Refresh
              900        ; Retry
              1209600    ; Expire
              3600       ; Minimum TTL
          )
          IN  NS  ns1.example.com.

      @   IN  A   192.168.1.2
      *   IN  A   192.168.1.2
    '';

    "hickory-dns/default/0.zone".text = ''
      $TTL 3D
      @               IN      SOA     example.com. root.example.com. (
                                      199609203       ; Serial
                                      28800   ; Refresh
                                      7200    ; Retry
                                      604800  ; Expire
                                      86400)  ; Minimum TTL
                              NS      example.com.
    '';

    "hickory-dns/default/127.0.0.1.zone".text = ''
      $TTL 3D
      @               IN      SOA     example.com. root.example.com. (
                                      199609203       ; Serial
                                      28800   ; Refresh
                                      7200    ; Retry
                                      604800  ; Expire
                                      86400)  ; Minimum TTL
                              NS      example.com.

      1                       PTR     localhost.
    '';

    "hickory-dns/default/255.zone".text = ''
      $TTL 3D
      @               IN      SOA     example.com. root.example.com. (
                                      199609203       ; Serial
                                      28800   ; Refresh
                                      7200    ; Retry
                                      604800  ; Expire
                                      86400)  ; Minimum TTL
                              NS      example.com.
    '';

    "hickory-dns/default/localhost.zone".text = ''
      $TTL 3D
      @               IN      SOA     example.com. root.example.com. (
                                      199609203       ; Serial
                                      28800   ; Refresh
                                      7200    ; Retry
                                      604800  ; Expire
                                      86400)  ; Minimum TTL
                              NS      example.com.

      localhost.              A        127.0.0.1
                              AAAA     ::1
    '';

    "hickory-dns/default/ipv6_1.zone".text = ''
      $TTL 3D
      @               IN      SOA     example.com. root.example.com. (
                                      199609203       ; Serial
                                      28800   ; Refresh
                                      7200    ; Retry
                                      604800  ; Expire
                                      86400)  ; Minimum TTL
                              NS      example.com.

      1                       PTR     localhost.
    '';
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362891
