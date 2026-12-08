From: "hhyyrylainen" <hhyyrylainen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrive: init at 1.6.0
Date: Tue, 08 Dec 2026 09:56:11 +0000
Message-ID: <521762.rc4838933874@nixpkgs.nixlore.dev>
In-Reply-To: <521762.patch.0b7fdf3ef062@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.patch.0b7fdf3ef062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r4838933874
X-GitHub-Login: hhyyrylainen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208095611.jVNXMJcAseQAbkAdRocKI3mGbHlMffyXN803F4HEUiM@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix

I'm not very familiar with Nix at all, but it seems to me that Thrive is being build here with avx always disabled? I don't recommend this as this can cost about 10-20% runtime performance (on systems that support AVX). The game should automatically fall back to the non-AVX variant of the libraries, however for that to work both the AVX and non-AVX variant need to be built and installed so that the game can pick during runtime which one it wants.
