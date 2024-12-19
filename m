From: "M4RC3L05" <M4RC3L05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: work with firefox.nativeMessagingHosts
Date: Thu, 19 Dec 2024 17:59:28 +0000
Message-ID: <347350.c2555439026@nixpkgs.nixlore.dev>
In-Reply-To: <347350@nixpkgs.nixlore.dev>
References: <347350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347350#issuecomment-2555439026
X-GitHub-Login: M4RC3L05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to include the `lib/mozilla/native-messaging-host/com.8bit.bitwarden.json` file in the `bitwarden-desktop` package, so users could optionally use `programs.firefox.nativeMessagingHosts.packages` to install it into Firefox?
>
> Context: Currently I do not have a `com.8bit.bitwarden.json` file anywhere, not in the Nix store and not in my home directory, cf. [#344073 (comment)](https://github.com/NixOS/nixpkgs/issues/344073#issuecomment-2543386302).

Looking into the bitwarden-desktop logs, it seems that we also need desktop_proxy to be present in the bin outputs, currently having this error while staring bitwarden:
```
17:51:27.392 › Error while generating manifests Error: Unable to find binary: /nix/store/hs40jamdw7kxvsmx9xrzb1bymgj29vcq-bitwarden-desktop-2024.12.0/bin/desktop_proxy
```From what it could observe this binary is what gets referenced in `com.8bit.bitwarden.json`
Given this example that is generated using the app image version:
```
{
  "name": "com.8bit.bitwarden",
  "description": "Bitwarden desktop <-> browser bridge",
  "path": "/tmp/.mount_bitwarNAdjO4/desktop_proxy",
  "type": "stdio",
  "allowed_extensions": [
    "{446900e4-71c2-419f-a6a7-df9c091e268b}"
  ]
}
```
I believe the temp dir stuff is related with app image.
