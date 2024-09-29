From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: add systemdSupport input
Date: Sun, 29 Sep 2024 12:21:11 +0000
Message-ID: <345107.rc1780031404@nixpkgs.nixlore.dev>
In-Reply-To: <345107.patch.d68f1d2354eb@nixpkgs.nixlore.dev>
References: <345107@nixpkgs.nixlore.dev> <345107.patch.d68f1d2354eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345107#discussion_r1780031404
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
> @@ -60,6 +61,7 @@
>    rfkillSupport ? true,
>    runTests ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
>    sndioSupport ? true,
> +  systemdSupport ? stdenv.hostPlatform.isLinux,

```suggestion
  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal
```
