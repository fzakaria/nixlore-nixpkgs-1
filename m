From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iosched: exclude loop devices by default; mention in release notes
Date: Mon, 10 Mar 2025 11:56:17 +0000
Message-ID: <385106.rc1987141910@nixpkgs.nixlore.dev>
In-Reply-To: <385106.patch.54bd09a515fb@nixpkgs.nixlore.dev>
References: <385106@nixpkgs.nixlore.dev> <385106.patch.54bd09a515fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385106#discussion_r1987141910
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/iosched.nix b/nixos/modules/hardware/iosched.nix
> @@ -6,24 +6,53 @@
> [...]
> +    concatStringsSep ", " (
> +      [
> +        ''SUBSYSTEM=="block"''
> +        ''ACTION=="add|change"''
> +        ''TEST=="queue/scheduler"''
> +      ]
> +      ++ optionals (rotational != null) [
> +        ''ATTR{queue/rotational}=="${if rotational then "1" else "0"}"''

FYI: `toString`ing a boolean does precisely this.
