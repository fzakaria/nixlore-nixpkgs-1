From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/os-release: add additional info
Date: Wed, 20 Nov 2024 20:12:42 +0000
Message-ID: <338461.c2489457999@nixpkgs.nixlore.dev>
In-Reply-To: <338461@nixpkgs.nixlore.dev>
References: <338461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338461#issuecomment-2489457999
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR causes a cascade of errors if `networking.domain` is not `null` but `networking.hostName` is an empty string (`""`). This is hard to work around on a system because the `os-release` content propagates into `initrd` configurations.

I've proposed a possible fix here: https://github.com/NixOS/nixpkgs/pull/357647
