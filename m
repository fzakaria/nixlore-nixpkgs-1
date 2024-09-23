From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quakejs: init at 0-unstable-2019-03-26
Date: Mon, 23 Sep 2024 09:18:54 +0000
Message-ID: <338177.rc1771038517@nixpkgs.nixlore.dev>
In-Reply-To: <338177.patch.b350f58b67a9@nixpkgs.nixlore.dev>
References: <338177@nixpkgs.nixlore.dev> <338177.patch.b350f58b67a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338177#discussion_r1771038517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quakejs/eula_env.patch b/pkgs/by-name/qu/quakejs/eula_env.patch
> @@ -0,0 +1,15 @@
> [...]
> +index 61c2ab7..727b327 100644
> +--- a/build/ioq3ded.js
> ++++ b/build/ioq3ded.js
> +@@ -9637,6 +9637,10 @@ function copyTempDouble(ptr) {
> +   		},LoadingProgress:function (frac) {
> +   			console.log('loaded ' + (frac*100).toFixed(2) + '%');
> +   		},PromptEULA:function (callback) {
> ++        if (process.env.EULAACCEPTED === 'true') {

```suggestion
+        if (process.env.QUAKEJS_ACCEPT_EULA === 'true') {
```
lets us a self descriptive variable name
