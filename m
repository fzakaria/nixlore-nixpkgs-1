From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Cinnamon 6.4
Date: Sun, 01 Dec 2024 01:27:45 +0000
Message-ID: <359855.c2509512654@nixpkgs.nixlore.dev>
In-Reply-To: <359855@nixpkgs.nixlore.dev>
References: <359855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359855#issuecomment-2509512654
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this will be a theme issue. I assume the `padding-top` is not good here?

Since Arc does not have explicit support for Cinnamon >= 5.6, per [`meson.build`](https://github.com/jnsh/arc-theme/blob/3fd4786f45ce18f06eb8c2efeee6510bb45fabe8/common/cinnamon/meson.build#L25) you can temporarily workaround the issue by editing [`common/cinnamon/5.4/sass/_common.scss`](https://github.com/jnsh/arc-theme/blob/20221218/common/cinnamon/5.4/sass/_common.scss):

```diff
diff --git a/common/cinnamon/5.4/sass/_common.scss b/common/cinnamon/5.4/sass/_common.scss
index 65468a4a..7ed4414e 100644
--- a/common/cinnamon/5.4/sass/_common.scss
+++ b/common/cinnamon/5.4/sass/_common.scss
@@ -1141,7 +1141,7 @@ StScrollBar {
 // Run dialog
 //
 .run-dialog {
-  padding: 0px 15px 10px 15px;
+  padding: 10px 15px 10px 15px;
   border-image: url("common-assets/misc/bg.svg") 9 9 9 9;
 
   > * { padding: 0; }
```

(I have no idea what a proper value will be, you can try adjust the numbers and find a good value). After updating the theme restart Cinnamon.
