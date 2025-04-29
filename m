From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: fix browser biometrics
Date: Tue, 29 Apr 2025 07:57:24 +0000
Message-ID: <374068.rc2065735203@nixpkgs.nixlore.dev>
In-Reply-To: <374068.patch.f7bae0c98eef@nixpkgs.nixlore.dev>
References: <374068@nixpkgs.nixlore.dev> <374068.patch.f7bae0c98eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374068#discussion_r2065735203
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -154,7 +158,11 @@ buildNpmPackage rec {
> [...]
>      runHook preInstall
>  
> -    mkdir $out
> +    mkdir -p $out/bin
> +    cp -r apps/desktop/desktop_native/target/release/desktop_proxy $out/bin
> +
> +    mkdir -p $out/lib/mozilla/native-messaging-hosts
> +    substituteAll ${./firefox-native-messaging-host.json} $out/lib/mozilla/native-messaging-hosts/com.8bit.bitwarden.json

suggestion: Please could you also add native messaging host support for Chromium-based browsers?
```suggestion
    substituteAll ${./chromium-messaging-host.json} $out/etc/chromium/native-messaging-hosts/com.8bit.bitwarden.json
```
The file `./chromium-messaging-host.json` should be something like this:
```json
{
  "name": "com.8bit.bitwarden",
  "description": "Bitwarden desktop <-> browser bridge",
  "path": "@out@/bin/desktop_proxy",
  "type": "stdio",
  "allowed_origins": [
    "chrome-extension://nngceckbapebfimnlniiiahkandclblb/",
    "chrome-extension://hccnnhgbibccigepcmlgppchkpfdophk/",
    "chrome-extension://jbkfoedolllekgbhcbcoahefnbanhhlh/",
    "chrome-extension://ccnckbpmaceehanjmeomladnmlffdjgn/"
  ]
}
```
Why do this? It would enable home-manager users to add this package to [programs.brave.nativeMessagingHosts](https://nix-community.github.io/home-manager/options.xhtml#opt-programs.brave.nativeMessagingHosts) (or any other [supported browser](https://github.com/nix-community/home-manager/blob/1ad123239957d40e11ef66c203d0a7e272eb48aa/modules/programs/chromium.nix#L10-L17). In contrast, the equivalent files created by the bitwarden desktop app when ticking the host auth and browser integration boxes [are only for a limited set of browsers](https://github.com/bitwarden/clients/issues/11750#issue-2618486465).
