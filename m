From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: limited upkeep
Date: Tue, 04 Jun 2024 23:23:00 +0000
Message-ID: <317311.rc1626739384@nixpkgs.nixlore.dev>
In-Reply-To: <317311.rc1626686088@nixpkgs.nixlore.dev>
References: <317311@nixpkgs.nixlore.dev> <317311.rc1626686088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317311#discussion_r1626739384
X-GitHub-Login: ankhers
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

It might be less about building. I was looking through the LFE git repo today and it made mention of OTP < 26 doing something one way, OTP 26 doing it another way, and future OTP versions doing something else. I don't remember the details. The point being we should test the resulting LFE binaries to see if it actually works when built with 27.
