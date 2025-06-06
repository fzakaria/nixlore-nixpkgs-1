From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] doc/release-notes/rl-2605: add notice about asio update
Date: Fri, 06 Jun 2025 09:54:23 +0000
Message-ID: <414478.patch.f5ea30e60880@nixpkgs.nixlore.dev>
In-Reply-To: <414478@nixpkgs.nixlore.dev>
References: <414478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414478/commits/f5ea30e608801d877d48877c65e31518a418f2f8
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 1c2b74db69fc..851a5cbd2e94 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -16,6 +16,11 @@
 
 - All Log4Shell vulnerability scanners were removed, as they were all unmaintained upstream and are no longer relevant given that the vulnerability has been fixed upstream for several years.
 
+- `asio` (standalone version of `boost::asio`) has been updated from 1.24.0 to 1.36.0. Some breaking changes were introduced between these
+  two versions, and the one affected most was the removal of `asio::io_service` in favor of `asio::io_context` in 1.33.0. `asio_1_32_0` is
+  retained for packages that have not completed migration. `asio_1_10` has been removed as no packages depend on it anymore.
+  `asio` also no longer propagates `boost` as it is used independent from `boost` in most cases.
+
 - `python3packages.pillow-avif-plugin` has been removed as the functionality is included in `python3packages.pillow` directly since version 11.3.
 
 ## Other Notable Changes {#sec-nixpkgs-release-26.05-notable-changes}
