From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.72.2 -> 3.89.0
Date: Tue, 24 Oct 2023 16:46:23 +0000
Message-ID: <263085.c1777630916@nixpkgs.nixlore.dev>
In-Reply-To: <263085@nixpkgs.nixlore.dev>
References: <263085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263085#issuecomment-1777630916
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pulumi also emits a bit of warnings now with how our `pulumi.withPackages` works (`warning: using pulumi-resource-random from $PATH`), but from a quick glance, there doesn't seem much we can do about it (except patching it away, which doesn't sound like the smartest thing to do).

Yeah, I talked to a pulumi guy, and he says the sdk's should ideally download  the plugins itself.
(Thats the main reason I dont like  using pulumi-bin, it bundles all the plugins, and that might not match the versions of the sdk  you use in the project)
The runtime auto-downloaded  plugins are (afaik) staticly built, so they work fine on nixos. (but no guarantee they will always be)
The only exception is the language-plugin, which need to exist in `PATH`.
