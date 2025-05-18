From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gupnp_1_6: Unbreak on Darwin
Date: Sun, 18 May 2025 00:43:10 +0000
Message-ID: <408126.c2888680671@nixpkgs.nixlore.dev>
In-Reply-To: <408126@nixpkgs.nixlore.dev>
References: <408126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408126#issuecomment-2888680671
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That does fix some of the tests but one still fails:

```
ok 1 /functional/creation
# Start of resource-group tests
# Start of discovery tests
# gssdp-net-DEBUG: Found lo0(127.0.0.1), appending
# gssdp-net-DEBUG: Found lo0(::1), appending
# gssdp-net-DEBUG: Found lo0(fe80::1), appending
# gssdp-net-DEBUG: Found en0(fe80::1c76:2d15:9f92:5c0d), appending
# gssdp-net-DEBUG: Found en0(2a01:4f8:d1:5716::2), appending
# gssdp-net-DEBUG: Found en0(49.12.162.22), prepending
# gssdp-net-DEBUG: Found en1(fe80::cdf:6f84:29de:e0a4), appending
# gssdp-net-DEBUG: Found en1(169.254.192.89), prepending
# gssdp-net-DEBUG: Found llw0(fe80::5884:d3ff:fe41:7283), appending
# gssdp-client-DEBUG: Created SSDP client 0x600003b2ca30
# gssdp-client-DEBUG:   iface_name : lo0
# gssdp-client-DEBUG:   host_ip    : 127.0.0.1
# gssdp-client-DEBUG:   port       : 0
# gssdp-client-DEBUG:   server_id  : Darwin/24.4.0 UPnP/1.0 GSSDP/1.6.3
# gssdp-client-DEBUG:   network    : 127.0.0.0/8
# gssdp-client-DEBUG:   index      : 1
# gssdp-client-DEBUG:   host_addr  : 0x60000192c7a0
# gssdp-client-DEBUG:   host_mask  : 0x60000022c8e0
not ok /functional/resource-group/discovery/ssdp:all - gssdp-client-FATAL-WARNING: Error sending SSDP packet to 239.255.255.250: Error sending message: Operation not permitted
Bail out!
```
