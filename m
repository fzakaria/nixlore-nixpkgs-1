From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireplumber: add `enableSystemd` option
Date: Thu, 30 May 2024 14:12:13 +0000
Message-ID: <315847.c2139649060@nixpkgs.nixlore.dev>
In-Reply-To: <315847@nixpkgs.nixlore.dev>
References: <315847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315847#issuecomment-2139649060
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i won't push this one then. actually it should be possible today to get the same effect without this PR, using `wireplumber.override { systemd = null; }`, i think the `-Dsystemd=auto` feature detection is just broken ~~upstream~~ **on our side**

edit: https://github.com/NixOS/nixpkgs/pull/63493 changed it so that any meson option declared as "auto" is forcibly enabled. `wireplumber.override { systemd = null; }` works if i remove our `-Dauto_features=enabled` flag (and let meson figure out the auto features for itself). the wording in [the announcement](https://discourse.nixos.org/t/psa-meson-now-building-all-auto-detected-features/3271) associated with the above PR is a little ambiguous... i think we might actually want `-Dauto_features=auto` (the default).
