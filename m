From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 01 Apr 2025 22:47:02 +0000
Message-ID: <388463.rc2023772103@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.0f3e6037500c@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.0f3e6037500c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2023772103
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
> @@ -103,10 +111,19 @@ stdenv.mkDerivation rec {
> [...]
> +          substituteInPlace src/lib-auth/test-password-scheme.c --replace-fail 'test_password_scheme("CRYPT", "{CRYPT}//EsnG9FLTKjo", "test");' ""
> +        ''
> +      else
> +        ''
> +          # DES-encrypted passwords are not supported by Nixpkgs anymore
> +          substituteInPlace src/auth/test-libpassword.c --replace-fail 'test_password_scheme("CRYPT", "{CRYPT}//EsnG9FLTKjo", "test");' ""
> +        ''
> +    )

```suggestion
    + let
      filePath =
        if lib.strings.versionAtLeast (lib.versions.majorMinor version) "2.4"
        then "src/lib-auth/test-password-scheme.c"
        else "src/auth/test-libpassword.c";
    in ''
      # DES-encrypted passwords are not supported by Nixpkgs anymore
      substituteInPlace ${filePath} --replace-fail 'test_password_scheme("CRYPT", "{CRYPT}//EsnG9FLTKjo", "test");' ""
    ''
```
