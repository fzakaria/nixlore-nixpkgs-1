From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-channel: do not set empty nix-path when disabling channels
Date: Tue, 20 Feb 2024 18:20:23 +0000
Message-ID: <273170.c1954808850@nixpkgs.nixlore.dev>
In-Reply-To: <273170@nixpkgs.nixlore.dev>
References: <273170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273170#issuecomment-1954808850
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a warning would go a long way to helping users out here. previously, i was setting:
```nix
nix.nixPath = [ "nixpkgs=/path/to/my/dev/fork/of/nixpkgs" ];
```

this was working for quite a while. eventually though i set `nix.channels.enable = false;` because i don't use channels, and this _seems_ to have had the unintended side-effect of breaking all my `#!nix-shell` scripts (though, i'm actually not sure if it was that change, or something else?)

anyway, there are people out there setting `nix.nixPath` for reasons entirely unrelated to channels. i ran into another person in the Nix Matrix room who hit this yesterday. nothing in the name of that option suggests it's about channels. so if there's no obvious "correct" behavior to choose, can we at least raise a warning if `nix.nixPath` is non-default while `nix.channels.enable = false`?
