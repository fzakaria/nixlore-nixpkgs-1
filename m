From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: don't login if image exists locally
Date: Sat, 17 Feb 2024 20:04:11 +0000
Message-ID: <288215.c1950296449@nixpkgs.nixlore.dev>
In-Reply-To: <288215@nixpkgs.nixlore.dev>
References: <288215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288215#issuecomment-1950296449
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you change the order? Make it so the registry login is always attempted, but the _fallback_ is to check if the image is cached. [Some like to provide `--pull=always`/`newer`](https://github.com/NixOS/nixpkgs/issues/172765#issuecomment-1176954502) to the backend, which then might fail.
