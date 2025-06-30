From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.omnom: test snapshot workflow
Date: Mon, 30 Jun 2025 07:22:02 +0000
Message-ID: <420506.rc2174398721@nixpkgs.nixlore.dev>
In-Reply-To: <420506.patch.9208872b04d6@nixpkgs.nixlore.dev>
References: <420506@nixpkgs.nixlore.dev> <420506.patch.9208872b04d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420506#discussion_r2174398721
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/omnom.nix b/nixos/tests/omnom.nix
> @@ -26,17 +31,116 @@ in
> [...]
> +                  uuid = "2b09138b-b2a5-4e14-b938-4e8ff510941d"
> +
> +                  service = FirefoxService(executable_path="${lib.getExe pkgs.geckodriver}")
> +                  profile = FirefoxProfile()
> +                  # manifest.json
> +                  profile.set_preference(
> +                      "extensions.webextensions.uuids",
> +                      '{"{f0bca7ce-0cda-41dc-9ea8-126a50fed280}": "' + uuid + '"}',

Can we perhaps clarify what this does? What's the part that comes before the uuid and what does this setting do?
