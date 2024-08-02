From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jadx: 1.4.7 -> 1.5.0
Date: Fri, 02 Aug 2024 04:18:18 +0000
Message-ID: <331397.c2264510787@nixpkgs.nixlore.dev>
In-Reply-To: <331397@nixpkgs.nixlore.dev>
References: <331397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331397#issuecomment-2264510787
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's caused by deps.json containing a platform-specific dependency. @chayleaf would you have any advice on how to fix this?
```diff
diff --git a/pkgs/tools/security/jadx/deps.json b/pkgs/tools/security/jadx/deps.json
index 83dc122c6a39..3acea5e9bc58 100644
--- a/pkgs/tools/security/jadx/deps.json
+++ b/pkgs/tools/security/jadx/deps.json
@@ -908,8 +908,8 @@
   "net/sf/launch4j#launch4j/3.50": {
    "pom": "sha256-1716EuPm1bR/Ou0p/4g89cTKnie3GWkQZnkzH6N+xy0="
   },
-  "net/sf/launch4j#launch4j/3.50/workdir-mac": {
-   "jar": "sha256-ciYD+rZJnfaTUvdmC5+Y8MSF6aREBAD/f6PWJ/kXOyQ="
+  "net/sf/launch4j#launch4j/3.50/workdir-linux": {
+   "jar": "sha256-lIYQ+neeFs1zX+wI+d+NfIZmWsbND1Kobh1QYW/msdo="
   },
   "net/sf/saxon#Saxon-HE/10.6": {
    "jar": "sha256-bQjfguTthrarsaAse3SiaPz8XgBOg7tP8AbsOlCb01Y=",
```
