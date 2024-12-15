From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prusa-slicer: 2.8.0 -> 2.8.1
Date: Sun, 15 Dec 2024 10:55:48 +0000
Message-ID: <358215.c2543821634@nixpkgs.nixlore.dev>
In-Reply-To: <358215@nixpkgs.nixlore.dev>
References: <358215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358215#issuecomment-2543821634
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mogorman Nice! I believe the patch to change `entry.is_regular_file()` to `boost::filesystem::is_regular_file(entry.path())` is no longer needed since they appear to have bumped up the lower version bound for Boost instead, in this commit: https://github.com/prusa3d/PrusaSlicer/commit/78a0470666c29b89160908167426b12b9f6c7094

It's been a while since I tested this, but could you confirm that it works with just overriding boost to `boost183`? (I'll try it out myself tonight too.)

@maxammann Good catch about the Curl version! I noticed the downloaded files being truncated to 0 bytes, but was actually not sure if it was caused by the same curl bug that delayed nixpkgs `24.11` a couple of weeks ago or not.

EDIT: Confirmed that it works with just setting the version to `boost183`, so the additional patch isn't necessary. As of version `2.9.0-beta1`, no patches are necessary to build it with Nix. Just the overrides for OCCT-7.6.1, Boost-1.83 and some older version of curl as noted above (though that last one isn't needed for compiling, but rather manifests as a bug at runtime).
