From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.11.0 -> 3.12.1
Date: Tue, 02 Apr 2024 15:05:52 +0000
Message-ID: <300343.rc1548075618@nixpkgs.nixlore.dev>
In-Reply-To: <300343.patch.f8b9215e9fe9@nixpkgs.nixlore.dev>
References: <300343@nixpkgs.nixlore.dev> <300343.patch.f8b9215e9fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300343#discussion_r1548075618
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
> @@ -33,187 +35,178 @@ beamPackages.mixRelease rec {
> [...]
> +          cat >> config/config.exs <<EOF
> +          Mix.Config.config :mime, :types, %{
> +            "application/xml" => ["xml"],
> +            "application/xrd+xml" => ["xrd+xml"],
> +            "application/jrd+json" => ["jrd+json"],
> +            "application/activity+json" => ["activity+json"],
> +            "application/ld+json" => ["activity+json"],
> +            "image/apng" => ["apng"]

May I ask why you are specifically including the `image/apng` MIME type?
