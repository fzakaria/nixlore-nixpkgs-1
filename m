From: "flacks" <flacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citrix-workspace: 24.5.0.76 -> 24.8.0.98
Date: Mon, 02 Dec 2024 16:25:06 +0000
Message-ID: <360106.rc1866160291@nixpkgs.nixlore.dev>
In-Reply-To: <360106.rc1866133772@nixpkgs.nixlore.dev>
References: <360106@nixpkgs.nixlore.dev> <360106.rc1866133772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360106#discussion_r1866160291
X-GitHub-Login: flacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
> @@ -201,7 +201,7 @@ stdenv.mkDerivation rec {
>      rm $out/opt/citrix-icaclient/lib/UIDialogLibWebKit.so || true
>  
>      # We support only Gstreamer 1.0
> -    rm $ICAInstDir/util/{gst_aud_{play,read},gst_*0.10,libgstflatstm0.10.so}
> +    rm $ICAInstDir/util/{gst_aud_{play,read},gst_*0.10,libgstflatstm0.10.so} || true

Since this package supports lots of older versions of Citrix (see sources.nix), I'm not sure if those are present in the older packages, hence the || true. I have not tested anything older than the last 2 releases as of this writing. I'm assuming some enterprises require older versions of Citrix to operate, given how slow businesses are to adopt newer versions sometimes. If those files are present for older Citrix versions, they may fail to launch. What should we do?
