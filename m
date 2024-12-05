From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: init at 0.9.0
Date: Thu, 05 Dec 2024 17:25:50 +0000
Message-ID: <338470.rc1871799656@nixpkgs.nixlore.dev>
In-Reply-To: <338470.rc1870286253@nixpkgs.nixlore.dev>
References: <338470@nixpkgs.nixlore.dev> <338470.rc1870286253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338470#discussion_r1871799656
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +      pango
> +      cairo
> +      gdk-pixbuf
> +      gtk2-x11
> +      libz
> +      libcap
> +      libsecret
> +      openssl_1_1

> Could we put it behind a feature flag, so that the default will not be marked as insecure immediately?

I'm not sure if that would be reasonable. As @Adamcake mentioned, those insecure packages are unfortunately needed so that RS3 can run in the first place. I don't think providing a feature flag that breaks half the app when set to false would help a lot, leaving it as insecure would be better.

Besides, the proper RS3 package in nixpkgs is also broken because of it, as is cinny and a whole lot of other apps, so this should be probably okay.
