From: "Miao ZhiCheng" <zhicheng.miao@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .envrc: add dotenv_if_exists
Date: Mon, 15 Jul 2024 22:09:26 +0000
Message-ID: <327493.patch.55e83f15964a@nixpkgs.nixlore.dev>
In-Reply-To: <327493@nixpkgs.nixlore.dev>
References: <327493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327493/commits/55e83f15964ae08bedb2896335f1e3ae1c1c5fdb
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .envrc | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.envrc b/.envrc
index 1d953f4bd735..015ab8ccf6f6 100644
--- a/.envrc
+++ b/.envrc
@@ -1 +1,6 @@
 use nix
+
+# following the advice from https://github.com/direnv/direnv/wiki/.envrc-Boilerplate
+# load developer's own local .env
+
+dotenv_if_exists || direnv status # https://direnv.net/man/direnv-stdlib.1.html
