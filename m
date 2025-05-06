From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] readest: 0.9.38 -> 0.9.40; add TTS dependencies
Date: Tue, 06 May 2025 20:30:57 +0000
Message-ID: <404705.rc2076233872@nixpkgs.nixlore.dev>
In-Reply-To: <404705.patch.881f02655e7d@nixpkgs.nixlore.dev>
References: <404705@nixpkgs.nixlore.dev> <404705.patch.881f02655e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404705#discussion_r2076233872
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -19,13 +19,13 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "readest";
>      repo = "readest";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-lr1bLNm68jeCjllVWpM07fkRy/PY1C3Ud8XMUQwIef4=";
> +    hash = "sha256-1GVWQ5Kckh5od3p1hCfv8vIzCfCY8cRvCBmSZKcF+Qk=";
>      fetchSubmodules = true;
>    };

This has been bothering me for a while, but I finally figured out how to make TTS work by adding gstreamer and its plugins to the runtime deps:

```diff
   buildInputs = [
     webkitgtk_4_1
     gtk3
     librsvg
     openssl
+    # TTS
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
   ];
```
