From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slimevr, slimevr-server: init at 0.13.2
Date: Sun, 08 Dec 2024 13:49:34 +0000
Message-ID: <356873.rc1874823998@nixpkgs.nixlore.dev>
In-Reply-To: <356873.patch.4b80c986dc33@nixpkgs.nixlore.dev>
References: <356873@nixpkgs.nixlore.dev> <356873.patch.4b80c986dc33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356873#discussion_r1874823998
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimevr/package.nix b/pkgs/by-name/sl/slimevr/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    [
> +      openssl.dev
> +      gst_all_1.gstreamer
> +      gst_all_1.gst-plugins-base
> +      gst_all_1.gst-plugins-good
> +      gst_all_1.gst-plugins-bad
> +    ]
> +    ++ lib.optionals stdenv.isLinux [

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isLinux [
```
Though this would also be caught by a treewide later.
