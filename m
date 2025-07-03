From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-ucm-conf-asahi: init at 8
Date: Thu, 03 Jul 2025 18:29:31 +0000
Message-ID: <420806.rc2183488541@nixpkgs.nixlore.dev>
In-Reply-To: <420806.rc2177468401@nixpkgs.nixlore.dev>
References: <420806@nixpkgs.nixlore.dev> <420806.rc2177468401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420806#discussion_r2183488541
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix b/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-FPrAzscc1ICSCQSqULaGLqG4UCq8GZU9XLV7TUSBBRM=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    find ucm2/conf.d -type f -exec install -Dm644 "{}" "$out/share/alsa/{}" \;

A wrapper like this could be used (another proof of concept)

```diff
diff --git a/pkgs/by-name/al/alsa-ucm-conf-asahi/wrapper.nix b/pkgs/by-name/al/alsa-ucm-conf-asahi/wrapper.nix
new file mode 100644
index 000000000000..60859b478d6b
--- /dev/null
+++ b/pkgs/by-name/al/alsa-ucm-conf-asahi/wrapper.nix
@@ -0,0 +1,15 @@
+{
+  alsa-ucm-conf-asahi,
+  alsa-ucm-conf,
+  symlinkJoin,
+  extraPackages ? [ ],
+}:
+
+symlinkJoin {
+  name = "alsa-ucm-conf-asahi-wrapped-${alsa-ucm-conf-asahi.version}";
+  inherit (alsa-ucm-conf-asahi) pname version;
+
+  paths = [ alsa-ucm-conf alsa-ucm-conf-asahi ] ++ extraPackages;
+
+  meta = alsa-ucm-conf-asahi.meta;
+}
```
