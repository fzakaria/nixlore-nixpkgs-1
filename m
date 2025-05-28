From: "zencraftr" <zencraftr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar-module-pomodoro: init at 0.2.1
Date: Wed, 28 May 2025 01:35:04 +0000
Message-ID: <411485.rc2110673549@nixpkgs.nixlore.dev>
In-Reply-To: <411485.patch.ab017c4d85dd@nixpkgs.nixlore.dev>
References: <411485@nixpkgs.nixlore.dev> <411485.patch.ab017c4d85dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411485#discussion_r2110673549
X-GitHub-Login: zencraftr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar-module-pomodoro/package.nix b/pkgs/by-name/wa/waybar-module-pomodoro/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "waybar-module-pomodoro";
> +  version = "0.2.1";

I am afraid the version is used in order to create the cache file, which allows the pomodoro to persist over sessions (e.g. reboots).

If I were to change the version name then one test would fail.
![2025-05-28-022558_hyprshot](https://github.com/user-attachments/assets/2df82428-5c3f-4391-b0a6-2dabf790c22c)
