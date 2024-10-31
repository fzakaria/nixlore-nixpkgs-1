From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iio-oscilloscope: init at 0.17
Date: Thu, 31 Oct 2024 09:33:09 +0000
Message-ID: <280521.rc1824147891@nixpkgs.nixlore.dev>
In-Reply-To: <280521.patch.b2aa67fb8190@nixpkgs.nixlore.dev>
References: <280521@nixpkgs.nixlore.dev> <280521.patch.b2aa67fb8190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280521#discussion_r1824147891
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ii/iio-oscilloscope/package.nix b/pkgs/by-name/ii/iio-oscilloscope/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "GTK+ based oscilloscope application for interfacing with various IIO devices";
> +    homepage = "https://wiki.analog.com/resources/tools-software/linux-software/iio_oscilloscope";
> +    mainProgram = "osc";
> +    license = licenses.gpl2Only;
> +    changelog = "https://github.com/analogdevicesinc/iio-oscilloscope/releases/tag/v${finalAttrs.version}-master";
> +    maintainers = with maintainers; [ chuangzhu ];

Add `platforms = linux;`.

Build fails on darwin.
