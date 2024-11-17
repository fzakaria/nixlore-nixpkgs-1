From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] upscaler: init at 1.4.0
Date: Sun, 17 Nov 2024 03:13:10 +0000
Message-ID: <356497.rc1845279815@nixpkgs.nixlore.dev>
In-Reply-To: <356497.patch.3431d2041aeb@nixpkgs.nixlore.dev>
References: <356497@nixpkgs.nixlore.dev> <356497.patch.3431d2041aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356497#discussion_r1845279815
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upscaler/package.nix b/pkgs/by-name/up/upscaler/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  passthru.updateScript = gitUpdater { };
> +
> +  postPatch = ''
> +    substituteInPlace upscaler/window.py \
> +      --replace-fail '"upscayl-bin",' '"${lib.getExe upscayl-ncnn}",'
> +  '';
> +
> +  nativeBuildInputs = [

```suggestion
  nativeBuildInputs = [
    glib # For `glib-compile-schemas`
    gtk4 # For `gtk-update-icon-cache`
```
