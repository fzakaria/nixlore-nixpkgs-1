From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Nixpkgs entrypoint lib, `<flake>.lib.nixpkgs.configure`, `(import <nixpkgs>).configure`
Date: Mon, 28 Apr 2025 06:07:32 +0000
Message-ID: <402298.rc2062943404@nixpkgs.nixlore.dev>
In-Reply-To: <402298.rc2062659919@nixpkgs.nixlore.dev>
References: <402298@nixpkgs.nixlore.dev> <402298.rc2062659919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402298#discussion_r2062943404
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/abs/default.nix b/pkgs/abs/default.nix

> The meaning of the `/abs/` folder is not immediately clear to me.

Remnant of a working title, "absolute", as opposed to relative to configuration parameters.

> I'd argue that this should not be inside `pkgs/` at all, because `pkgs` implies the **result** of calling this function.

In my mind, `pkgs` was always the Nixpkgs part of the `nixpkgs` repo, coincidentally matching the `pkgs` identifier, but you're right. It's confusing this way.
How about `nixpkgs/`? Then we have a decent correspondence between this repo's components (including potentially as [libraries](https://github.com/NixOS/nixpkgs/pull/398332)) and their paths. Then only significant exception is that `pkgs/` isn't inside of `nixpkgs/` for historical reasons and convenience.
