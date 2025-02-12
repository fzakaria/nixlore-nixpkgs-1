From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: fix browser biometrics
Date: Wed, 12 Feb 2025 10:03:23 +0000
Message-ID: <374068.rc1952340033@nixpkgs.nixlore.dev>
In-Reply-To: <374068.patch.f7bae0c98eef@nixpkgs.nixlore.dev>
References: <374068@nixpkgs.nixlore.dev> <374068.patch.f7bae0c98eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374068#discussion_r1952340033
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/firefox-native-messaging-host.json b/pkgs/by-name/bi/bitwarden-desktop/firefox-native-messaging-host.json
> @@ -0,0 +1,7 @@
> +{
> +  "name": "com.8bit.bitwarden",
> +  "description": "Bitwarden desktop <-> browser bridge",
> +  "path": "@out@/bin/desktop_proxy",

If it is only consumed by firefox in this way, we might put it in paths like `$out/libexec/bitwarden` to avoid messing up with PATH.
