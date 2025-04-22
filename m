From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linien-gui: fix build
Date: Tue, 22 Apr 2025 16:03:44 +0000
Message-ID: <400799.rc2054421325@nixpkgs.nixlore.dev>
In-Reply-To: <400799.rc2054180989@nixpkgs.nixlore.dev>
References: <400799@nixpkgs.nixlore.dev> <400799.rc2054180989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400799#discussion_r2054421325
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linien-gui/package.nix b/pkgs/by-name/li/linien-gui/package.nix
> @@ -4,16 +4,44 @@
> [...]
> +      # NOTE: Both of these packages in principal support building against
> +      # Numpy 2 and using with Numpy 1, but unfortunately we still have to
> +      # rebuild them using Numpy 1 because we don't have yet good separation of
> +      # runtime v.s build time depdencies in our Python ecosystem. See:
> +      #
> +      # https://discourse.nixos.org/t/several-comments-about-priorities-and-new-policies-in-the-python-ecosystem/51790
> +      pandas = loosenNumpy super.pandas "numpy>=2.0";
> +      scipy = loosenNumpy super.scipy "numpy>=2.0.0,<2.5";

> If you prefer we can do this in a separate PR. But I definitely think it should be done in those packages because the override might otherwise break with the next update.

I prefer doing it all in this - single PR.
