From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ytermusic: return cargo.lock to git version
Date: Mon, 24 Mar 2025 23:50:01 +0000
Message-ID: <390235.c2749658831@nixpkgs.nixlore.dev>
In-Reply-To: <390235@nixpkgs.nixlore.dev>
References: <390235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390235#issuecomment-2749658831
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lite5h4dow 
you can update the Cargo.lock by running `cargo update time` in the root of the ytermusic repository,
then generate a diff with `git diff > $PATH-TO-NIXPKGS/pkgs/by-name/yt/ytermusic/time-crate.patch`.

tack this in just below the `src` of your `package.nix`
```nix
  # The `time` crate doesn't build on Rust 1.80+
  # https://github.com/NixOS/nixpkgs/issues/332957
  cargoPatches = [ ./time-crate.patch ];
```
and finally update the `cargoHash`; that should fix it all :)
