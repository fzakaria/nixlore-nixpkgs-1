From: "steinuil" <steinuil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcamera: IPA modules do not have a valid signature
Date: Mon, 28 Oct 2024 14:59:32 +0000
Message-ID: <351842.c2441835166@nixpkgs.nixlore.dev>
In-Reply-To: <351842@nixpkgs.nixlore.dev>
References: <351842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351842#issuecomment-2441835166
X-GitHub-Login: steinuil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just finished rebuilding my system with the `postFixup` step restored in the overlay and I can confirm that it fixes the signing issue and makes the camera work in normal applications.

Also I found #230289 which has some discussion about this signing issue with regards to reproducibility. I *think* that since the private key is provided before building, re-signing these shared libraries should not cause this package to be unreproducible again, but maybe @Mic92 will know more about this.
