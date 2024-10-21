From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/nginx: cautionary note about HSTS includeSubdomains
Date: Mon, 21 Oct 2024 18:30:16 +0000
Message-ID: <350302.patch.843aa8a01ff9@nixpkgs.nixlore.dev>
In-Reply-To: <350302@nixpkgs.nixlore.dev>
References: <350302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350302/commits/843aa8a01ff9c4da228c5594f255ef3fb4864d1a
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/vhost-options.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index ab2a87796919..a5f6f7edc785 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -282,6 +282,11 @@ with lib;
           that e.g. if the virtual host is `https://www.example.com` it also
           sets the HSTS policy for `https://sub.www.example.com`.
 
+          This can be especially helpful if you have rarely-visited subdomains
+          of a frequently-visited parent domain, but it can also be hazardous
+          since it can enable HSTS for a subdomain which doesn't actually
+          support HTTPS, which would make it fully inaccessible.
+
           ::: {.note}
           "Sibling" domains like https://mail.example.com are not affected.
           :::
