From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xscreensaver: Add service module and suid wrapper patch
Date: Thu, 16 Nov 2023 13:12:14 +0000
Message-ID: <267697.rc1395672106@nixpkgs.nixlore.dev>
In-Reply-To: <267697.patch.9b4e2fe5e088@nixpkgs.nixlore.dev>
References: <267697@nixpkgs.nixlore.dev> <267697.patch.9b4e2fe5e088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267697#discussion_r1395672106
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xs/xscreensaver/xscreensaver-wrapper-prefix.patch b/pkgs/by-name/xs/xscreensaver/xscreensaver-wrapper-prefix.patch
> @@ -0,0 +1,32 @@
> +--- a/driver/xscreensaver.c
> ++++ b/driver/xscreensaver.c
> +@@ -253,6 +253,8 @@
> + #undef MAX
> + #define MAX(x,y)((x)>(y)?(x):(y))
> + 
> ++/* Define the default wrapper prefix here, for NixOS */
> ++#define NIXOS_WRAPPER_PREFIX "@substituteWithWrapperPrefix@"

```suggestion
+#define NIXOS_WRAPPER_PREFIX "@wrapperPrefix@"
```
