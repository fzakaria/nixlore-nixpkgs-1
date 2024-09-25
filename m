From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opencv with cuda support
Date: Wed, 25 Sep 2024 06:40:10 +0000
Message-ID: <338315.c2373162387@nixpkgs.nixlore.dev>
In-Reply-To: <338315@nixpkgs.nixlore.dev>
References: <338315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338315#issuecomment-2373162387
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `cudaPackages = final.cudaPackages_12_3;`

If people are targeting `aarch64-linux`, 12.2 should be used, because 12.3 somehow lacks `cuda_compat`, which is needed for `aarch64` builds:

    cudaPackages = self.cudaPackages_12_2;
