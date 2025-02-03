From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jacktrip: 2.4.1 -> 2.5.1
Date: Mon, 03 Feb 2025 20:11:20 +0000
Message-ID: <377913.c2631969910@nixpkgs.nixlore.dev>
In-Reply-To: <377913@nixpkgs.nixlore.dev>
References: <377913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377913#issuecomment-2631969910
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build issue is caused by this: https://github.com/jacktrip/jacktrip/issues/1380

I disabled libsamplerate to get it to build: https://github.com/NixOS/nixpkgs/commit/cf5dacfa4415f1908ac8d0ae1f9462d4c44479fe

like was done for Fedora: https://github.com/jacktrip/jacktrip/issues/1380#issuecomment-2619582160

I tried to just download the dependency like here, but that does work: https://github.com/NixOS/nixpkgs/blob/bfb7a882678e518398ce9a31a881538679f6f092/pkgs%2Fby-name%2Fpr%2Fpragtical%2Fpackage.nix#L41

```
       > Downloading libsamplerate source from https://github.com/libsndfile/libsamplerate/archive/refs/tags/0.2.2.tar.gz
       > Downloading file of unknown size.
       > Download libsamplerate...
       >   -> Subproject exists but has no meson.build file.
```
