From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump all* JDK packages
Date: Tue, 12 Mar 2024 12:34:18 +0000
Message-ID: <286267.rc1521385716@nixpkgs.nixlore.dev>
In-Reply-To: <286267@nixpkgs.nixlore.dev>
References: <286267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286267#discussion_r1521385716
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/21.nix b/pkgs/development/compilers/openjdk/21.nix
> @@ -14,8 +14,8 @@
>  let
>    version = {
>      feature = "21";
> -    interim = "";
> -    build = "35";
> +    interim = ".0.3";
> +    build = "1";

What about something like this:
```nix
  # Format: $MAJOR.$MINOR.$SECURITY+$BUILD
  # See https://openjdk.org/jeps/223
  majorVersion = "21";
  fullVersion = "21.0.2+13"; # GA version

  openjdk = stdenv.mkDerivation {
    pname = "openjdk" + lib.optionalString headless "-headless";
    version = fullVersion;

    src = fetchFromGitHub {
      owner = "openjdk";
      repo = "jdk${majorVersion}u";
      rev = "jdk-${fullVersion}";
      hash = "sha256-cgKrlUng/43eHHAZ9vponZ42DwS474fwlZCX/C0fLzQ=";
    };

# ...
    configureFlags = [
      # "--with-version-build=${version.build}" <- Delete this
      "--with-version-string=${fullVersion}"
```
