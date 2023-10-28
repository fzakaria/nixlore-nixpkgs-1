From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Sat, 28 Oct 2023 05:09:28 +0000
Message-ID: <263242.rc1375169409@nixpkgs.nixlore.dev>
In-Reply-To: <263242.patch.14ff056b465b@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.patch.14ff056b465b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1375169409
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      libsoup_3
> +      glib-networking
> +    ]
> +    ++ (with gst_all_1; [
> +      gst-plugins-base
> +      gst-plugins-good
> +      gstreamer
> +    ]);

```suggestion
  buildInputs = [
    libadwaita
    # needed for gstreamer https
    libsoup_3
    glib-networking
  ] ++ (with gst_all_1; [
    gst-plugins-base
    gst-plugins-good
    gstreamer
  ]);
```
