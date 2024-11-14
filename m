From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rygel: include the PipeWire GStreamer plugin
Date: Thu, 14 Nov 2024 14:55:23 +0000
Message-ID: <355558.rc1842366318@nixpkgs.nixlore.dev>
In-Reply-To: <355558.rc1841688744@nixpkgs.nixlore.dev>
References: <355558@nixpkgs.nixlore.dev> <355558.rc1841688744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355558#discussion_r1842366318
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/rygel/package.nix b/pkgs/by-name/ry/rygel/package.nix
> @@ -95,6 +96,12 @@ stdenv.mkDerivation (finalAttrs: {
>      patchShebangs data/xml/process-xml.py
>    '';
>  
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${pipewire}/lib/gstreamer-1.0"

@bobby285271 Thanks. My eyes totally glazed over the PipeWire plugin there in that output at first. I've got this:

```
    --prefix 'GST_PLUGIN_SYSTEM_PATH_1_0' ':' '/nix/store/mhp5jkwqgyz0s7klvpl23x3axgvn6msm-pipewire-1.2.6/lib/gstreamer-1.0:/nix/store/svr57k3p2bvw6a4kqsk6nyr6yrrsfsvw-gstreamer-1.24.7/lib/gstreamer-1.0:/nix/store/fya1nllqf03fm2fvxjl7m7x0gpnlhh8v-gst-plugins-base-1.24.7/lib/gstreamer-1.0:/nix/store/b28ks0qisdd7y7axvvzy3j5h1d24d4z7-gst-plugins-bad-1.24.7/lib/gstreamer-1.0:/nix/store/93dk53n3jjix4ym2mg4dp294qc31gv6q-gst-editing-services-1.24.7/lib/gstreamer-1.0:/nix/store/275gz6gnq3qdf2zkwa9kyql2jw3alszz-gst-plugins-good-1.24.7/lib/gstreamer-1.0:/nix/store/l75bsivp44jps2jqi1wwgirc25q8l179-gst-plugins-ugly-1.24.7/lib/gstreamer-1.0' 
```

Sorry for the confusion, I've updated the commit.
