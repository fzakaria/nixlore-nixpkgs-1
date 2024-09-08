From: "nakato" <nakato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/firewall: fix reverse path check failures with IPsec"
Date: Sun, 08 Sep 2024 23:37:25 +0000
Message-ID: <339393.c2336864513@nixpkgs.nixlore.dev>
In-Reply-To: <339393@nixpkgs.nixlore.dev>
References: <339393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339393#issuecomment-2336864513
X-GitHub-Login: nakato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
linuxKernel.packagesFor (linux_6_10.override {
  kernelPatches = [
    ...
  ];

  autoModules = false;

  structuredExtraConfig = with lib.kernel; {
    FB = lib.mkForce no;
    DRM = lib.mkForce no;
    SOUND = no;
    INFINIBAND = lib.mkForce no;
    ACPI = no;
    CAN = no;
    NFC = no;
    NET_9P = no;
    XEN = lib.mkForce no;
    XEN_DOM0 = lib.mkForce no;
    ...

    # Enable device specific drivers
    PCIE_MEDIATEK = yes;
    PCIE_MEDIATEK_GEN3 = yes;
    ...

    NF_TABLES = yes;
    NETFILTER_NETLINK_HOOK = module;
    NETFILTER_NETLINK_ACCT = module;
    NETFILTER_NETLINK_QUEUE = module;
    NETFILTER_NETLINK_LOG = module;
    NETFILTER_NETLINK_OSF = module;
    NF_CONNTRACK_MARK = yes;
    NF_CONNTRACK_LABELS = yes;
    NF_CONNTRACK_AMANDA = module;
    NF_CONNTRACK_FTP = module;
    NF_CONNTRACK_H323 = module;
    NF_CONNTRACK_IRC = module;
    NF_CONNTRACK_NETBIOS_NS = module;
    NF_CONNTRACK_SNMP = module;
    NF_CONNTRACK_PPTP = module;
    NF_CONNTRACK_SANE = module;
    NF_CONNTRACK_SIP = module;
    NF_CONNTRACK_TFTP = module;
    NF_CT_NETLINK = module;
    NF_CT_NETLINK_TIMEOUT = module;
    NFT_NUMGEN = module;
    NFT_CT = module;
    NFT_CONNLIMIT = module;
    NFT_FIB_IPV4 = module;
    NFT_FIB_IPV6 = module;
    NFT_FIB_INET = module;
    NFT_LOG = module;
    NFT_LIMIT = module;
    NFT_MASQ = module;
    NFT_REDIR = module;
    NFT_NAT = module;
    NFT_TUNNEL = module;
    NFT_QUOTA = module;
    NFT_REJECT = module;
    NFT_COMPAT = module;
    NFT_HASH = module;
    NFT_SOCKET = module;
    NFT_OSF = module;
    NFT_TPROXY = module;
    NFT_SYNPROXY = module;
    NF_DUP_NETDEV = module;
    NFT_DUP_NETDEV = module;
    NFT_FWD_NETDEV = module;
    NF_FLOW_TABLE = module;
  };
});
```
