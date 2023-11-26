From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: refactoring of `package` option
Date: Sun, 26 Nov 2023 13:47:29 +0000
Message-ID: <267261.c1826789196@nixpkgs.nixlore.dev>
In-Reply-To: <267261@nixpkgs.nixlore.dev>
References: <267261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267261#issuecomment-1826789196
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Ah, yeah, you're right](https://github.com/NixOS/nixpkgs/pull/270013/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22R32650).

That's not exactly what I meant when I wrote the previous answer. I forgot about that bad PR that added `wrapSway`, without `lib.makeOverridable`. But that can be easily fixed. The problem I was talking about is in the module. Right now, the default value of `programs.sway.package` is an internal variable, not a package, which is then used to apply overrides to it:


https://github.com/NixOS/nixpkgs/blob/fd44c780f0e79e69e6ccde779f9f19c89669f215/nixos/modules/programs/wayland/sway.nix#L29-L47

So if you change `programs.sway.package` to any value, the other module options will not be applied to your package, even if they could be. This is exactly what I meant when I said:

> Furthermore, even if you set a wrapped fork, the other options will not be applied to your package
