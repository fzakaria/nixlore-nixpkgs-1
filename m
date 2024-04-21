From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vivaldi-ffmpeg-codecs on aarch64
Date: Sun, 21 Apr 2024 09:40:51 +0000
Message-ID: <304751.c2067980752@nixpkgs.nixlore.dev>
In-Reply-To: <304751@nixpkgs.nixlore.dev>
References: <304751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304751#issuecomment-2067980752
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the request. The awkward part of this package is that it is taken from IIRC [this snap](https://snapcraft.io/chromium-ffmpeg). That snap is only available for AMD64 and i386. As noted in my last PR that updates the package (https://github.com/NixOS/nixpkgs/pull/243786#issue-1806531197), it would be better to build it from source. That would _probably_ make an aarch64 build possible as well.

I remember doing some research on this, and that it turned out to be a minefield. If you download the official deb from the Vivaldi website, and open `data.tar.xz/opt/vivaldi/update-ffmpeg` (which is how you would get ffmpeg on Debian based systems), you're met with the following snippet in the script:

```sh
# Temporarily disable on ARM systems because there are no suitable libs (2023-05-26)
case amd64 in
  arm*|aarch64)
    echo "No suitable FFMpeg libs to enable proprietary media are currently available"
    exit 0
    ;;
esac
```

If you Google the problem, you see some posts for Fedora and Arch asking about aarch64 ffmpeg. Some of those posts had a solution in February last year, but that solution no longer works.

I'm afraid that getting this to work on aarch64 is going to be very difficult, at the very least until the Vivaldi devs themselves find a way to support it in general. Once they do, we could just take their `update-ffmpeg` script and package the essence of it in a Nix derivation. That's what the current derivation is anyway.
