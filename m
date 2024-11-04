From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd: Consolidate the wantedBy of user and system units behind a autoStart boolean option
Date: Mon, 04 Nov 2024 14:56:35 +0000
Message-ID: <353371.c2454933816@nixpkgs.nixlore.dev>
In-Reply-To: <353371@nixpkgs.nixlore.dev>
References: <353371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353371#issuecomment-2454933816
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is not the name. It's the semantics. The point is I'm not fan of `defaultAutostartTarget`.  I think we should have a toggle that enables/disables processing the `{wanted,upheld,required}By` and friends sections completely.    Not have an option that modifies `wantedBy`. 

Some untis don't even use `wantedBy` for startup. Some use `upholdsBy` or `requiredBy`.

Hence me suggesting that this option should affect all of them or non at all. 

Similar to how upstream systemd has the https://www.freedesktop.org/software/systemd/man/latest/systemd.preset.html file (which we don't have on NixOS).

If a unit is enabled every option `[Install]` is applied. If it's disabled none is applied.


e.g. your usecase could be done with:

```
systemd.services.minecraft = {
  wantedBy = ["multi-user.target" "some-other-thing.target" ];
  install = false;    # minecraft.service is still on the machine; but the  `multi-user.target.wants.d` and `some-other-thing.target.wants.d` directories don't get a symlink to `minecraft.service`
  script = "my-server";
};
```
