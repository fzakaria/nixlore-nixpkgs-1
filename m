From: "Kaukov" <Kaukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caffeine-ng segmentation faults after some time
Date: Wed, 13 Aug 2025 20:28:08 +0000
Message-ID: <364077.c3185638507@nixpkgs.nixlore.dev>
In-Reply-To: <364077@nixpkgs.nixlore.dev>
References: <364077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364077#issuecomment-3185638507
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the issue comes from the commit of the tagged latest version of `caffeine-ng`. I added an overlay to my configuration and with the main branch it works perfectly fine without crashing:

```nix
final: prev: {
	  caffeine-ng = prev.caffeine-ng.overrideAttrs (old: {
	    src = prev.fetchFromGitea {
	      domain = "codeberg.org";
	      owner = "WhyNotHugo";
	      repo = "caffeine-ng";
	      rev = "main";
	      hash = "sha256-4kLa9tW4FiN0rNHpW9i61099Xferykaj7eCHL+YhUjQ=";
	    };

	    patches = [
	      ../patches/caffeine-ng.patch
	    ];
	  });
	}
```

As for the patch, it should be modified as such, as listed in the `patches` array:

```diff
diff --git a/meson.build b/meson.build
index 3e4f9ea..5b82861 100644
--- a/meson.build
+++ b/meson.build
@@ -2,10 +2,6 @@ project(
     'caffeine-ng',
     version: run_command('./scripts/read_version.sh', check: true).stdout().strip(),
     meson_version: '>=0.63.0',
-    default_options: [
-      # The default can yield broken results.
-      'python.install_env=auto'
-    ]
 )

 dependency('pygobject-3.0')
```
