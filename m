From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lklWithFirewall: fail on unused kconfig options
Date: Sat, 12 Dec 2026 02:13:53 +0000
Message-ID: <601132.patch.64ffe42c54aa@nixpkgs.nixlore.dev>
In-Reply-To: <601132@nixpkgs.nixlore.dev>
References: <601132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601132/commits/64ffe42c54aab5a6562f6ad3862e226064510aee
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while I don't know what the 18 removed options do (or were _supposed_ to do), removing them does not change anything about the final build result

catching this kind of drift should help prevent surprises with future lkl updates (foreshadowing)
---
 .../lk/lkl/lkl-defconfig-enable-nftables       | 18 ------------------
 pkgs/by-name/lk/lkl/package.nix                | 10 ++++++++++
 2 files changed, 10 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/lk/lkl/lkl-defconfig-enable-nftables b/pkgs/by-name/lk/lkl/lkl-defconfig-enable-nftables
index 2de3bc662ee0..54cd7fe3859e 100644
--- a/pkgs/by-name/lk/lkl/lkl-defconfig-enable-nftables
+++ b/pkgs/by-name/lk/lkl/lkl-defconfig-enable-nftables
@@ -13,7 +13,6 @@ CONFIG_IP6_NF_MATCH_RT=y
 CONFIG_IP6_NF_MATCH_SRH=y
 CONFIG_IP6_NF_NAT=y
 CONFIG_IP6_NF_RAW=y
-CONFIG_IP6_NF_SECURITY=y
 CONFIG_IP6_NF_TARGET_HL=y
 CONFIG_IP6_NF_TARGET_MASQUERADE=y
 CONFIG_IP6_NF_TARGET_NPT=y
@@ -31,8 +30,6 @@ CONFIG_IP_NF_MATCH_RPFILTER=y
 CONFIG_IP_NF_MATCH_TTL=y
 CONFIG_IP_NF_NAT=y
 CONFIG_IP_NF_RAW=y
-CONFIG_IP_NF_SECURITY=y
-CONFIG_IP_NF_TARGET_CLUSTERIP=y
 CONFIG_IP_NF_TARGET_ECN=y
 CONFIG_IP_NF_TARGET_MASQUERADE=y
 CONFIG_IP_NF_TARGET_NETMAP=y
@@ -54,15 +51,12 @@ CONFIG_NETFILTER_NETLINK_LOG=y
 CONFIG_NETFILTER_NETLINK_OSF=y
 CONFIG_NETFILTER_NETLINK_QUEUE=y
 CONFIG_NETFILTER_NETLINK=y
-CONFIG_NETFILTER_SKIP_EGRESS=y
 CONFIG_NETFILTER_SYNPROXY=y
-CONFIG_NETFILTER_XTABLES_COMPAT=y
 CONFIG_NETFILTER_XTABLES=y
 CONFIG_NETFILTER_XT_CONNMARK=y
 CONFIG_NETFILTER_XT_MARK=y
 CONFIG_NETFILTER_XT_MATCH_ADDRTYPE=y
 CONFIG_NETFILTER_XT_MATCH_BPF=y
-CONFIG_NETFILTER_XT_MATCH_CGROUP=y
 CONFIG_NETFILTER_XT_MATCH_CLUSTER=y
 CONFIG_NETFILTER_XT_MATCH_COMMENT=y
 CONFIG_NETFILTER_XT_MATCH_CONNBYTES=y
@@ -81,7 +75,6 @@ CONFIG_NETFILTER_XT_MATCH_HELPER=y
 CONFIG_NETFILTER_XT_MATCH_HL=y
 CONFIG_NETFILTER_XT_MATCH_IPCOMP=y
 CONFIG_NETFILTER_XT_MATCH_IPRANGE=y
-CONFIG_NETFILTER_XT_MATCH_IPVS=y
 CONFIG_NETFILTER_XT_MATCH_L2TP=y
 CONFIG_NETFILTER_XT_MATCH_LENGTH=y
 CONFIG_NETFILTER_XT_MATCH_LIMIT=y
@@ -91,9 +84,7 @@ CONFIG_NETFILTER_XT_MATCH_MULTIPORT=y
 CONFIG_NETFILTER_XT_MATCH_NFACCT=y
 CONFIG_NETFILTER_XT_MATCH_OSF=y
 CONFIG_NETFILTER_XT_MATCH_OWNER=y
-CONFIG_NETFILTER_XT_MATCH_PHYSDEV=y
 CONFIG_NETFILTER_XT_MATCH_PKTTYPE=y
-CONFIG_NETFILTER_XT_MATCH_POLICY=y
 CONFIG_NETFILTER_XT_MATCH_QUOTA=y
 CONFIG_NETFILTER_XT_MATCH_RATEEST=y
 CONFIG_NETFILTER_XT_MATCH_REALM=y
@@ -107,18 +98,14 @@ CONFIG_NETFILTER_XT_MATCH_TCPMSS=y
 CONFIG_NETFILTER_XT_MATCH_TIME=y
 CONFIG_NETFILTER_XT_MATCH_U32=y
 CONFIG_NETFILTER_XT_NAT=y
-CONFIG_NETFILTER_XT_SET=y
-CONFIG_NETFILTER_XT_TARGET_AUDIT=y
 CONFIG_NETFILTER_XT_TARGET_CHECKSUM=y
 CONFIG_NETFILTER_XT_TARGET_CLASSIFY=y
 CONFIG_NETFILTER_XT_TARGET_CONNMARK=y
-CONFIG_NETFILTER_XT_TARGET_CONNSECMARK=y
 CONFIG_NETFILTER_XT_TARGET_CT=y
 CONFIG_NETFILTER_XT_TARGET_DSCP=y
 CONFIG_NETFILTER_XT_TARGET_HL=y
 CONFIG_NETFILTER_XT_TARGET_HMARK=y
 CONFIG_NETFILTER_XT_TARGET_IDLETIMER=y
-CONFIG_NETFILTER_XT_TARGET_LED=y
 CONFIG_NETFILTER_XT_TARGET_LOG=y
 CONFIG_NETFILTER_XT_TARGET_MARK=y
 CONFIG_NETFILTER_XT_TARGET_MASQUERADE=y
@@ -128,7 +115,6 @@ CONFIG_NETFILTER_XT_TARGET_NFQUEUE=y
 CONFIG_NETFILTER_XT_TARGET_NOTRACK=y
 CONFIG_NETFILTER_XT_TARGET_RATEEST=y
 CONFIG_NETFILTER_XT_TARGET_REDIRECT=y
-CONFIG_NETFILTER_XT_TARGET_SECMARK=y
 CONFIG_NETFILTER_XT_TARGET_TCPMSS=y
 CONFIG_NETFILTER_XT_TARGET_TCPOPTSTRIP=y
 CONFIG_NETFILTER_XT_TARGET_TEE=y
@@ -146,7 +132,6 @@ CONFIG_NF_CONNTRACK_MARK=y
 CONFIG_NF_CONNTRACK_NETBIOS_NS=y
 CONFIG_NF_CONNTRACK_PPTP=y
 CONFIG_NF_CONNTRACK_SANE=y
-CONFIG_NF_CONNTRACK_SECMARK=y
 CONFIG_NF_CONNTRACK_SIP=y
 CONFIG_NF_CONNTRACK_SNMP=y
 CONFIG_NF_CONNTRACK_TFTP=y
@@ -198,7 +183,6 @@ CONFIG_NFT_BRIDGE_META=y
 CONFIG_NFT_BRIDGE_REJECT=y
 CONFIG_NFT_COMPAT=y
 CONFIG_NFT_CONNLIMIT=y
-CONFIG_NFT_COUNTER=y
 CONFIG_NFT_CT=y
 CONFIG_NFT_DUP_IPV4=y
 CONFIG_NFT_DUP_IPV6=y
@@ -216,7 +200,6 @@ CONFIG_NFT_LOG=y
 CONFIG_NFT_MASQ=y
 CONFIG_NFT_NAT=y
 CONFIG_NFT_NUMGEN=y
-CONFIG_NFT_OBJREF=y
 CONFIG_NFT_OSF=y
 CONFIG_NF_TPROXY_IPV4=y
 CONFIG_NF_TPROXY_IPV6=y
@@ -232,5 +215,4 @@ CONFIG_NFT_SOCKET=y
 CONFIG_NFT_SYNPROXY=y
 CONFIG_NFT_TPROXY=y
 CONFIG_NFT_TUNNEL=y
-CONFIG_NFT_XFRM=y
 CONFIG_BRIDGE=y
diff --git a/pkgs/by-name/lk/lkl/package.nix b/pkgs/by-name/lk/lkl/package.nix
index 919634fe5587..d69c674ca884 100644
--- a/pkgs/by-name/lk/lkl/package.nix
+++ b/pkgs/by-name/lk/lkl/package.nix
@@ -62,6 +62,16 @@ stdenv.mkDerivation {
     cat ${./lkl-defconfig-enable-nftables} >> arch/lkl/configs/defconfig
   '';
 
+  postBuild = lib.optionalString firewallSupport ''
+    missing=$(grep -vFxf .config ${./lkl-defconfig-enable-nftables} || [ $? -eq 1 ])
+    if [ -n "$missing" ]; then
+      echo "the following options defined in ${./lkl-defconfig-enable-nftables} are missing from the final .config file:"
+      echo "$missing"
+      echo "this usually means they either don't exist, or have been disabled by another option they depend on."
+      exit 1
+    fi
+  '';
+
   installPhase = ''
     mkdir -p $out/bin $lib/lib $dev
 
