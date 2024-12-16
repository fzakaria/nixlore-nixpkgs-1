From: "thomasfinstad" <thomasfinstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_curl_8.11.0_=E2=86=92_8.11.1?=
Date: Mon, 16 Dec 2024 15:49:44 +0000
Message-ID: <365525.c2545988163@nixpkgs.nixlore.dev>
In-Reply-To: <365525@nixpkgs.nixlore.dev>
References: <365525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365525#issuecomment-2545988163
X-GitHub-Login: thomasfinstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paparodeo  Thank you for the link, I looked through the PRs, but only the open ones I guess. While I am very pleased that it is in the pipeline, it feels a bit slow for a patch release to take weeks, especially since it seems the 8.11.0 version of curl breaks quite a few things as evident by the patches already included as a back-porting measure.

Anyways until it is fixed this is the overlay I use as a workaround for flatpak in-case anyone is in need of the same fix

```nix
  (
    final: prev:
    let
      curl-version = "8.11.1";

      curl-8-11-1 = prev.curl.overrideAttrs {
        version = curl-version;

        src = prev.fetchurl {
          urls = [
            "https://curl.haxx.se/download/curl-${curl-version}.tar.xz"
            "https://github.com/curl/curl/releases/download/curl-${
              builtins.replaceStrings [ "." ] [ "_" ] curl-version
            }/curl-${curl-version}.tar.xz"
          ];
          hash = "sha256-x8p9tIsJCXQ+rvNCUNoCwZvGHU8dzt1mA/EJQJU2q1Y=";
        };

        patches = [ ];
      };
    in
    {
      flatpak = prev.flatpak.overrideAttrs (
        finalAttrs: prevAttrs: {
          buildInputs =
            if
              (!builtins.hasAttr "version" prev.curl || builtins.compareVersions prev.curl.version "8.11.0" > 0)
            then
              builtins.throw "Overlay ${__curPos.file} is no longer needed as of curl v8.11.1"
            else
              lib.lists.remove prev.curl prevAttrs.buildInputs ++ [ curl-8-11-1 ];
        }
      );
    }
  )
```
I do not recommend trying to overlay the curl pkg itself as that will rebuild so so many things and will take forever.
