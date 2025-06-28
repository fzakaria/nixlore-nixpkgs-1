From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prosody: 0.12.4 -> 13.0.2
Date: Sat, 28 Jun 2025 04:59:03 +0000
Message-ID: <417221.c3014965625@nixpkgs.nixlore.dev>
In-Reply-To: <417221@nixpkgs.nixlore.dev>
References: <417221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417221#issuecomment-3014965625
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw some errors trying to find TLS directories… might needs something like in the config if it is missing

```lua
      c2s_direct_tls_ports = { 5223 }
      c2s_direct_tls_ssl = {
          certificate = "${certDir}/fullchain.pem";
          key = "${certDir}/key.pem";
      }
      s2s_direct_tls_ports = { 5270 }
      s2s_direct_tls_ssl = {
          certificate = "${certDir}/fullchain.pem";
          key = "${certDir}/key.pem";
      }
      https_ssl = {
          certificate = "${certDir}/fullchain.pem";
          key = "${certDir}/key.pem";
      }
```
