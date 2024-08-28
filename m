From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Wed, 28 Aug 2024 23:07:34 +0000
Message-ID: <326102.rc1735378768@nixpkgs.nixlore.dev>
In-Reply-To: <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev> <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#discussion_r1735378768
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +  copyDesktopItems,
> +  jre,
> +}:
> +let
> +  # we cache potentially unstable upstream inputs (icon and .zip file) via https://web.archive.org - this is a standard procedure in Nixpkgs
> +  icon128 = fetchurl {
> +    url = "https://web.archive.org/web/20240623123147/https://dl.flathub.org/repo/appstream/x86_64/icons/128x128/de.lernsoftware_filius.Filius.png";
> +    sha256 = "sha256-xES6RWf2KiNsukD6GwTuPyiDI6SseADGLb1AkBSTgd8=";

```suggestion
    hash = "sha256-xES6RWf2KiNsukD6GwTuPyiDI6SseADGLb1AkBSTgd8=";
```
We should ask upstream to add this to the repository so all users get the increased image quality.
