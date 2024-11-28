From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iio-oscilloscope: init at 0.17
Date: Thu, 28 Nov 2024 07:22:27 +0000
Message-ID: <322262.rc1861629806@nixpkgs.nixlore.dev>
In-Reply-To: <322262.patch.38d4b288452c@nixpkgs.nixlore.dev>
References: <322262@nixpkgs.nixlore.dev> <322262.patch.38d4b288452c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322262#discussion_r1861629806
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ii/iio-oscilloscope/package.nix b/pkgs/by-name/ii/iio-oscilloscope/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=maybe-uninitialized";
> +  cmakeFlags = [ "-DCMAKE_POLKIT_PREFIX=${placeholder "out"}" ];
> +
> +  meta = with lib; {
> +    description = "Analog Devices' oscilloscope software for Industrial IO (IIO) devices";
> +    homepage = "https://wiki.analog.com/resources/tools-software/linux-software/iio_oscilloscope";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.free;
```
Fairly certain this isn't part of standard GPLv2
>  * - Neither the name of Analog Devices, Inc. nor the names of its
> *   contributors may be used to endorse or promote products derived
> *   from this software without specific prior written permission.
