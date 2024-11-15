From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima: fix build on Linux
Date: Fri, 15 Nov 2024 01:47:57 +0000
Message-ID: <356050.rc1843089405@nixpkgs.nixlore.dev>
In-Reply-To: <356050.patch.179d274b6e8a@nixpkgs.nixlore.dev>
References: <356050@nixpkgs.nixlore.dev> <356050.patch.179d274b6e8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356050#discussion_r1843089405
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
> @@ -39,10 +39,19 @@ buildGoModule rec {
> [...]
> +  preCheck =
> +    if stdenv.hostPlatform.isLinux then
> +      ''
> +        # Workaround for: could not create "/homeless-shelter/.lima/_config" directory: mkdir /homeless-shelter: permission denied
> +        export LIMA_HOME="$(mktemp --directory)"
> +      ''
> +    else
> +      null;

Let’s perhaps just do this unconditionally, if it doesn’t harm anything on macOS?
