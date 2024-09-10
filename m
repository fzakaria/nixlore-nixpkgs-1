From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfer: init at v0.2.0
Date: Tue, 10 Sep 2024 07:53:18 +0000
Message-ID: <324637.c2339929544@nixpkgs.nixlore.dev>
In-Reply-To: <324637@nixpkgs.nixlore.dev>
References: <324637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324637#issuecomment-2339929544
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason for this appears to be that the package somehow depends upon `nixpkgs#gnome3.zenity` for file selection. `nix shell nixpkgs#gnome3.zenity github:hakan-demirli/nixpkgs/surfer#surfer -c surfer` works as expected.

This is because it's using https://github.com/PolyMeilex/rfd/blob/e0e725ec9a426acf7c93d9877c41e230fcee3fac/src/backend/linux/zenity.rs to open file picker. We can just wrap it with zenity.
