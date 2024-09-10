From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfer: init at v0.2.0
Date: Tue, 10 Sep 2024 02:50:17 +0000
Message-ID: <324637.c2339504457@nixpkgs.nixlore.dev>
In-Reply-To: <324637@nixpkgs.nixlore.dev>
References: <324637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324637#issuecomment-2339504457
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While this appears to build and is largely functional, any attempt to use functions involving the file picker fail with `[ERROR] pick_file error No such file or directory (os error 2)`.

The reason for this appears to be that the package somehow depends upon `nixpkgs#gnome3.zenity` for file selection. `nix shell nixpkgs#gnome3.zenity github:hakan-demirli/nixpkgs/surfer#surfer -c surfer` works as expected.
