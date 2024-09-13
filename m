From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Fri, 13 Sep 2024 15:46:09 +0000
Message-ID: <341598.rc1759098144@nixpkgs.nixlore.dev>
In-Reply-To: <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev> <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#discussion_r1759098144
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crab-hole.nix b/nixos/modules/services/networking/crab-hole.nix
> @@ -0,0 +1,352 @@
> [...]
> +        default = "/var/lib/crab-hole";
> +        description = "Crab-holes data directory.";
> +      };
> +
> +      config = mkOption {
> +        default = null;
> +        description = "Crab-holes config";
> +

An example would be great. You can reuse [upstream example](https://github.com/LuckyTurtleDev/crab-hole/blob/main/example-config.toml) here using https://pseitz.github.io/toml-to-json-online-converter/ and https://json-to-nix.pages.dev
It's better to make it smaller though
```suggestion
        example = {
          downstream = [
            {
              listen = "localhost";
              port = 8080;
              protocol = "udp";
            }
            {
              listen = "[::]";
              port = 8053;
              protocol = "udp";
            }
            {
              certificate = "dns.example.com.crt";
              key = "dns.example.com.key";
              listen = "[::]";
              port = 8054;
              protocol = "tls";
              timeout_ms = 3000;
            }
            {
              certificate = "dns.example.com.crt";
              dns_hostname = "dns.example.com";
              key = "dns.example.com.key";
              listen = "[::]";
              port = 8055;
              protocol = "https";
              timeout_ms = 3000;
            }
            {
              certificate = "dns.example.com.crt";
              dns_hostname = "dns.example.com";
              key = "dns.example.com.key";
              listen = "127.0.0.1";
              port = 8055;
              protocol = "quic";
              timeout_ms = 3000;
            }
          ];
          api = {
            admin_key = "1234";
            listen = "127.0.0.1";
            port = 8080;
            show_doc = true;
          };
          blocklist = {
            allow_list = [
              "file:///allowed.txt"
            ];
            include_subdomains = true;
            lists = [
              "https://raw.githubusercontent.com/StevenBlack/hosts/master/alternates/fakenews-gambling-porn/hosts"
              "https://s3.amazonaws.com/lists.disconnect.me/simple_tracking.txt"
              "file:///blocked.txt"
            ];
          };
          upstream = {
            name_servers = [
              {
                protocol = "tls";
                socket_addr = "[2606:4700:4700::1111]:853";
                tls_dns_name = "1dot1dot1dot1.cloudflare-dns.com";
                trust_nx_responses = false;
              }
              {
                protocol = "tls";
                socket_addr = "[2606:4700:4700::1001]:853";
                tls_dns_name = "1dot1dot1dot1.cloudflare-dns.com";
                trust_nx_responses = false;
              }
              {
                protocol = "tls";
                socket_addr = "1.1.1.1:853";
                tls_dns_name = "1dot1dot1dot1.cloudflare-dns.com";
                trust_nx_responses = false;
              }
              {
                protocol = "tls";
                socket_addr = "1.0.0.1:853";
                tls_dns_name = "1dot1dot1dot1.cloudflare-dns.com";
                trust_nx_responses = false;
              }
            ];
            options = {
              validate = true;
            };
          };
        };
```
