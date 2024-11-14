From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rygel: include the PipeWire GStreamer plugin
Date: Thu, 14 Nov 2024 13:21:29 +0000
Message-ID: <355558.rc1842211986@nixpkgs.nixlore.dev>
In-Reply-To: <355558.rc1841688744@nixpkgs.nixlore.dev>
References: <355558@nixpkgs.nixlore.dev> <355558.rc1841688744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355558#discussion_r1842211986
X-GitHub-Login: bobby285271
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

> Testing that, it's not added automatically to `GST_PLUGIN_SYSTEM_PATH_1_0`

Hmmm, I was looking the wrapper (`cat ./result/bin/rygel`) and I don't expect this to happen? (see also [this](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+GST_PLUGIN_SYSTEM_PATH_1_0+lang%3Ash&type=code) and [this](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks), it should be done as soon as `lib/gstreamer-1.0` exists, with setup-hook of `gst_all_1.gstreamer`) :thinking:

https://github.com/user-attachments/assets/4737580d-59da-4437-926c-65d3462980a2
