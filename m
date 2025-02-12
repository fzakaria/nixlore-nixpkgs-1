From: "nyawox" <nyawox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: fix browser biometrics
Date: Wed, 12 Feb 2025 19:30:17 +0000
Message-ID: <374068.rc1953280302@nixpkgs.nixlore.dev>
In-Reply-To: <374068.rc1952336299@nixpkgs.nixlore.dev>
References: <374068@nixpkgs.nixlore.dev> <374068.rc1952336299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374068#discussion_r1953280302
X-GitHub-Login: nyawox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/firefox-native-messaging-host.json b/pkgs/by-name/bi/bitwarden-desktop/firefox-native-messaging-host.json
> @@ -0,0 +1,7 @@
> +{
> +  "name": "com.8bit.bitwarden",
> +  "description": "Bitwarden desktop <-> browser bridge",
> +  "path": "@out@/bin/desktop_proxy",
> +  "type": "stdio",
> +  "allowed_extensions": ["{446900e4-71c2-419f-a6a7-df9c091e268b}"]

hardcoded [here](https://github.com/bitwarden/clients/blob/42090d7f155e4e5cecc60c6c44b846dcad6e0e7a/apps/desktop/src/main/native-messaging.main.ts#L145). when I tested this previously, iirc, there was an unknown issue with writing json containing the correct desktop_proxy path to home directory (or something along those line, I’ve forgotten the specifics). But from what i see, it now seems to function properly. can anyone else confirm? If bitwarden-desktop itself can generate the correct json this can be safely removed. (that is, if leaving on $out/bin is acceptable. or perhaps patch [this](https://github.com/bitwarden/clients/blob/42090d7f155e4e5cecc60c6c44b846dcad6e0e7a/apps/desktop/src/main/native-messaging.main.ts#L438) to refer `libexec` instead)
