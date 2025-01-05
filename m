From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] earlyoom: use upstream systemd service and add proper test
Date: Sun, 05 Jan 2025 02:47:43 +0000
Message-ID: <331580.rc1903185715@nixpkgs.nixlore.dev>
In-Reply-To: <331580.rc1903101812@nixpkgs.nixlore.dev>
References: <331580@nixpkgs.nixlore.dev> <331580.rc1903101812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331580#discussion_r1903185715
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
> @@ -127,8 +136,11 @@ in
> [...]
>      extraArgs = mkOption {
>        type = types.listOf types.str;
> -      default = [];
> -      example = [ "-g" "--prefer '(^|/)(java|chromium)$'" ];
> +      default = [ ];
> +      example = [
> +        "-g"
> +        "--prefer '(^|/)(java|chromium)$'"

@msfjarvis Thanks, finally was looking into why my earlyoom service hasn't worked for a few days and saw this PR.
