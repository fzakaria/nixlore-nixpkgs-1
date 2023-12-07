From: "sivizius" <sivizius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schildichat-{web,desktop}: remove due to lack of maintenance
Date: Thu, 07 Dec 2023 10:36:29 +0000
Message-ID: <272270.rc1418746461@nixpkgs.nixlore.dev>
In-Reply-To: <272270.patch.824785fdcab3@nixpkgs.nixlore.dev>
References: <272270@nixpkgs.nixlore.dev> <272270.patch.824785fdcab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272270#discussion_r1418746461
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -841,6 +841,8 @@ mapAliases ({
>    s2n = s2n-tls; # Added 2021-03-03
>    sane-backends-git = sane-backends; # Added 2021-02-19
>    scantailor = scantailor-advanced; # Added 2022-05-26
> +  schildichat-web = throw "'schildichat-web' has been removed as it is unmaintained and does not receive security fixes.\nPlease participate in upstream discussion on getting out new releases:\nhttps://github.com/SchildiChat/schildichat-desktop/issues/212\nhttps://github.com/SchildiChat/schildichat-desktop/issues/215"; # ADded 2023-12-05
> +  schildichat-desktop = throw "'schildichat-desktop' has been removed as it is unmaintained and does not receive security fixes.\nPlease participate in upstream discussion on getting out new releases:\nhttps://github.com/SchildiChat/schildichat-desktop/issues/212\nhttps://github.com/SchildiChat/schildichat-desktop/issues/215"; # Added 2023-12-05

Maybe:

```nix
inherit (lib.genAttrs 
  [ "schildichat-web" "schildichat-desktop" "schildichat-desktop-wayland" ] 
  (name: throw ''
    '${name}' has been removed as it is unmaintained and does not receive security fixes.
    Please participate in upstream discussion on getting out new releases:
    https://github.com/SchildiChat/schildichat-desktop/issues/212
    https://github.com/SchildiChat/schildichat-desktop/issues/215'')
  ) schildichat-web schildichat-desktop schildichat-desktop-wayland; # Added 2023-12-05
```

or less dirty:

```nix
} // lib.genAttrs 
  [ "schildichat-web" "schildichat-desktop" "schildichat-desktop-wayland" ] 
  (name: throw ''
    '${name}' has been removed as it is unmaintained and does not receive security fixes.
    Please participate in upstream discussion on getting out new releases:
    https://github.com/SchildiChat/schildichat-desktop/issues/212
    https://github.com/SchildiChat/schildichat-desktop/issues/215'') # Added 2023-12-05
// {
```

NOTE: Added `schildichat-desktop-wayland`.
NOTE: No line break between `215` and `''` is intended as this should not add a final line feed character. The line break after the initial `''` however does not insert a new line.
