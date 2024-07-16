From: "rsniezek" <rsniezek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: 1.0.4 -> 1.0.5
Date: Tue, 16 Jul 2024 20:50:23 +0000
Message-ID: <326152.rc1680051071@nixpkgs.nixlore.dev>
In-Reply-To: <326152.patch.dffdc50d9926@nixpkgs.nixlore.dev>
References: <326152@nixpkgs.nixlore.dev> <326152.patch.dffdc50d9926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326152#discussion_r1680051071
X-GitHub-Login: rsniezek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
> @@ -9,28 +9,29 @@
> [...]
> +    url =
> +      if stdenv.isDarwin then
> +        "https://github.com/ProtonMail/inbox-desktop/releases/download/${version}/Proton.Mail-darwin-${darwinArch}-${version}.zip"
> +      else
> +        "https://github.com/ProtonMail/inbox-desktop/releases/download/${version}/proton-mail_${version}_amd64.deb";
> +    sha256 =
> +      {
> +        x86_64-linux = "sha256-En5vkTHYtwN6GMgbtyhzsPqknOPRO9KlTqZfbBFaIFQ=";

How about moving this to a let binding as well? I'm not sure how this fares in nix world but this kind of incoherence is making me uneasy 🙂 other than this small nitpick (which can be ignored) this LGTM
