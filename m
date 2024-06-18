From: "caffineehacker" <caffineehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages_5.rocblas
Date: Tue, 18 Jun 2024 17:16:03 +0000
Message-ID: <302412.c2176597980@nixpkgs.nixlore.dev>
In-Reply-To: <302412@nixpkgs.nixlore.dev>
References: <302412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302412#issuecomment-2176597980
X-GitHub-Login: caffineehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rocblas is in the cache (https://hydra.nixos.org/search?query=rocblas), but Ollama was doing an override so it resulted in a cache miss. Does it work if you use nixpkgs after this commit: https://github.com/NixOS/nixpkgs/commit/fbb5b1be5bbce4ee12d0c05030d1acbd75ace3a8

I can confirm on my system I was getting a cache miss, but now it is able to use rocblas from Hydra after syncing past that point for nixpkgs.


Edit: Another note is that overriding rocblas the way you are doesn't entirely work. It will override a direct reference, but I find that other rocmPackages (e.g. rocsolver and hipblas) still refer to a non-overridden version of rocblas. I'm still trying to figure out the proper way to do that override.
