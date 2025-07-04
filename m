From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] networking: clarify search and domain option descriptions
Date: Fri, 04 Jul 2025 03:49:54 +0000
Message-ID: <422270.patch.8e70f11f887a@nixpkgs.nixlore.dev>
In-Reply-To: <422270@nixpkgs.nixlore.dev>
References: <422270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422270/commits/8e70f11f887a1e399990374b7ba1c40799a9a753
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no canonical way to set a system domain name any longer. The one
we previously used was the NIS/YP one, but that is pointless these days.

The hostname is set up through /etc/hostname, but hostname(5) states that
it should only contain 64 7-bit ASCII characters, so it cannot be used
to cover the domain name.

We still support setting the domain name to complete the `fqdn` option
and as a central option to reference the domain name from. If anyone
wants a NIS/YP domain name set, do it yourself..

We then clarify that the domain option has nothing to do with DNS
resolution anymore and search should be configured instead.

Finally explain the purpose of the ndots option in the context of search
domains, since they decide when we stop considering the search domains
when querying names with more than one dot.
---
 nixos/modules/tasks/network-interfaces.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 00c0b4049fd0..7d5b25bf10c4 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -707,7 +707,9 @@ in
       ];
       type = types.listOf types.str;
       description = ''
-        The list of search paths used when resolving domain names.
+        The list of domain search paths that are considered for resolving
+        hostnames with fewer dots than configured in the `ndots` option,
+        which defaults to 1 if unset.
       '';
     };
 
@@ -716,7 +718,11 @@ in
       example = "home.arpa";
       type = types.nullOr types.str;
       description = ''
-        The domain.  It can be left empty if it is auto-detected through DHCP.
+        The system domain name. Used to populate the {option}`fqdn` value.
+
+        ::: {.warning}
+        The domain name is not configured for DNS resolution purposes, see {option}`search` instead.
+        :::
       '';
     };
 
