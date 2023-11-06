From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.licenses.parity70: mark non-free
Date: Mon, 06 Nov 2023 16:23:23 +0000
Message-ID: <265873.patch.fd000085d879@nixpkgs.nixlore.dev>
In-Reply-To: <265873@nixpkgs.nixlore.dev>
References: <265873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265873/commits/fd000085d879151639371f0f7deab70175760d74
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This licenses forces licensees to share changes made for personal use.
I think this makes this a non-free license.

As part of its license review process, Debian applies the Desert
Island and Dissident tests[1], both of which this license fails as far as
I can tell.

AFAICT, It hasn't been reviewed by any of the usual suspects (Debian,
Fedora, FSF), but if any of them do make a determination on it, we can
take that into account and update our own view.

[1]: https://people.debian.org/~bap/dfsg-faq.html#testing
---
 lib/licenses.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index d9555ca66cb9..23adc8adee99 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -943,6 +943,8 @@ in mkLicense lset) ({
     spdxId = "Parity-7.0.0";
     fullName = "Parity Public License 7.0.0";
     url = "https://paritylicense.com/versions/7.0.0.html";
+    free = false;
+    redistributable = true;
   };
 
   php301 = {
