From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: add and update dependencies
Date: Thu, 22 May 2025 19:31:52 +0000
Message-ID: <408544.rc2103270171@nixpkgs.nixlore.dev>
In-Reply-To: <408544.rc2101083187@nixpkgs.nixlore.dev>
References: <408544@nixpkgs.nixlore.dev> <408544.rc2101083187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408544#discussion_r2103270171
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
> @@ -25,11 +27,14 @@ flutter327.buildFlutterApplication rec {
>      gst_all_1.gst-plugins-base
>      gst_all_1.gst-plugins-good
>      gst_all_1.gst-plugins-bad
> +    killall
> +    piper-tts

If i replace the `postInstall`'s line with this one

```sh
    ln --symbolic ${lib.debug.traceVal (lib.getExe piper-tts)} $out/bin/piper
```

And then build with this command

```sh
nix build '.#pied'
```

I get this in output

```txt
trace: /nix/store/d1fpamgyix7vkssvf24dcw1b0c99978y-piper-2023.11.14-2/bin/piper
```
