From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_spotube:_3.8.3_=E2=86=92_3.9.0_|_add_aarch64-li?= =?utf-8?q?nux_support.?=
Date: Mon, 30 Dec 2024 16:02:31 +0000
Message-ID: <368631.rc1899643568@nixpkgs.nixlore.dev>
In-Reply-To: <368631.rc1899636461@nixpkgs.nixlore.dev>
References: <368631@nixpkgs.nixlore.dev> <368631.rc1899636461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368631#discussion_r1899643568
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -1,63 +1,63 @@
> [...]
> +        "x86_64-darwin" = fetchArtifact {
> +          filename = "Spotube-macos-universal.dmg";
> +          hash = "sha256-wwIIKY+bmMJZigc2AK/QMg142uvZ+D6LOddzedJM5f8=";
> +        };
> +        "aarch64-darwin" = fetchArtifact {
> +          filename = "Spotube-macos-universal.dmg";
> +          hash = "sha256-wwIIKY+bmMJZigc2AK/QMg142uvZ+D6LOddzedJM5f8=";
> +        };

Personally, I think it's better to have the sources attrset contain the derivations instead of just the data.

This way we could expose `sources` as `passthru.sources` which would allow us to easily fetch and update all FOD hashes at the same time.

Example from my recent pending PR:
https://github.com/NixOS/nixpkgs/blob/645e841fa609a8df25fc9e269280044a24bfc054/pkgs/by-name/vo/voicevox-core/package.nix#L13-L44

In this case, we would have to do `passthru = { inherit sources; };` because we're using two different builders
