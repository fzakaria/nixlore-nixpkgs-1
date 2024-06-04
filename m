From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: limited upkeep
Date: Tue, 04 Jun 2024 22:45:40 +0000
Message-ID: <317311.rc1626686088@nixpkgs.nixlore.dev>
In-Reply-To: <317311.patch.e73d7ffc6b9c@nixpkgs.nixlore.dev>
References: <317311@nixpkgs.nixlore.dev> <317311.patch.e73d7ffc6b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317311#discussion_r1626686088
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -93,7 +93,7 @@ in
>    # appropriate Erlang/OTP version.
>    packages = {
>      erlang = self.packages.${self.latestVersion};
> -
> +    erlang_27 = self.packagesWith self.interpreters.erlang_27;

I literally tried doing this today but `nix-build -A beam.packages.erlang_27` will fail due to LFE. I asked about this in Slack waiting to hear back.
