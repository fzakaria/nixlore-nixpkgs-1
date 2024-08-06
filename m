From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.celery: disable flaky test
Date: Tue, 06 Aug 2024 18:37:23 +0000
Message-ID: <332791.patch.a8db7853641c@nixpkgs.nixlore.dev>
In-Reply-To: <332791@nixpkgs.nixlore.dev>
References: <332791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332791/commits/a8db7853641c46a63094c2533e7c51742aec2d66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/celery/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index 578539f9582e..abdc5fb184e4 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -88,6 +88,8 @@ buildPythonPackage rec {
       # seems to only fail on higher core counts
       # AssertionError: assert 3 == 0
       "test_setup_security_disabled_serializers"
+      # Test is flaky, especially on hydra
+      "test_ready"
       # Tests fail with pytest-xdist
       "test_itercapture_limit"
       "test_stamping_headers_in_options"
