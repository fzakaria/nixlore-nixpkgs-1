From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Sat, 13 Jul 2024 08:36:16 +0000
Message-ID: <324248.c2226823176@nixpkgs.nixlore.dev>
In-Reply-To: <324248@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#issuecomment-2226823176
X-GitHub-Login: siddarthkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do we gain from limiting the accepted versions?

in any project limiting Xcode version prevents developers from installing bleeding edge versions of `Xcode` and having their app break. Earlier `xcode-wrapper` achieved this by providing one version and an allowHigher flag. However a versions list is more explicit and allows us more control over what are acceptable `Xcode` versions for any given project.

you can see how we use this wrapper here in status-mobile -> https://github.com/status-im/status-mobile/blob/develop/nix/overlay.nix#L60
