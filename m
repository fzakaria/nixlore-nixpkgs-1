From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: fix programs not found error in scripts
Date: Wed, 02 Oct 2024 07:53:31 +0000
Message-ID: <345841.c2387844776@nixpkgs.nixlore.dev>
In-Reply-To: <345841@nixpkgs.nixlore.dev>
References: <345841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345841#issuecomment-2387844776
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need to use `mkForce` here? Why can't we just add the necessary entries to the unit's path with the normal priority?

It will just conflict if we don't assign a high priority like `lib.mkForce`
```log
┃        error: The option `systemd.user.services.waybar.environment.PATH' has conflicting definition values:
┃        - In `/nix/store/r2hk87rfvc5fpfbl2bj64a3x7mcq9f6c-source/nixos/modules/system/boot/systemd/user.nix': "/nix/store/0kg70s…
┃        - In `/nix/store/af6yhh8isjs196cxy3p6yxb8i1la1vwr-source/system/hyprland': "/run/wrappers/bin:/etc/profiles/per-user/%u/…
┃        Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```

Though I believe we could assign a lower priority than mkForce but still higher than normal like 90 (99 is the limit).


Or we could define the unit ourselves instead of relying on the package provided one (just like before).
