From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: 1.0.4 -> 1.0.5
Date: Fri, 12 Jul 2024 15:43:03 +0000
Message-ID: <326152.rc1676123625@nixpkgs.nixlore.dev>
In-Reply-To: <326152.patch.dffdc50d9926@nixpkgs.nixlore.dev>
References: <326152@nixpkgs.nixlore.dev> <326152.patch.dffdc50d9926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326152#discussion_r1676123625
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
> @@ -9,28 +9,29 @@
> [...]
> +        "https://github.com/ProtonMail/inbox-desktop/releases/download/${version}/Proton.Mail-darwin-${darwinArch}-${version}.zip"
> +      else
> +        "https://github.com/ProtonMail/inbox-desktop/releases/download/${version}/proton-mail_${version}_amd64.deb";
> +    sha256 =
> +      {
> +        x86_64-linux = "sha256-En5vkTHYtwN6GMgbtyhzsPqknOPRO9KlTqZfbBFaIFQ=";
> +        x86_64-darwin = universalDarwinHash;
> +        aarch64-darwin = universalDarwinHash;

This looks more like a coincidence than anything else. I find highly unlikely this was done on purpose.

Would prefer to still keep the hashes separately, even if they are the same for this specific release.
