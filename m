From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recoll: fix darwin build
Date: Mon, 19 Feb 2024 03:10:19 +0000
Message-ID: <272854.rc1493957477@nixpkgs.nixlore.dev>
In-Reply-To: <272854.patch.2dfa764fba0b@nixpkgs.nixlore.dev>
References: <272854@nixpkgs.nixlore.dev> <272854.patch.2dfa764fba0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272854#discussion_r1493957477
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/search/recoll/0001-no-qtgui-darwin-bundle.patch b/pkgs/applications/search/recoll/0001-no-qtgui-darwin-bundle.patch
> @@ -0,0 +1,234 @@
> [...]
> +index a0ef314..42d4633 100644
> +--- a/qtgui/recoll.pro.in
> ++++ b/qtgui/recoll.pro.in
> +@@ -180,202 +180,7 @@ windows {
> +   }
> + }
> +
> +-macx: {

I think we can make this patch smaller with
```diff
 }
 
-macx: {
+if(false) {
   QCBUILDLOC=Qt_6_4_2_for_macOS
```
