From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Thu, 28 Nov 2024 21:59:04 +0000
Message-ID: <341095.rc1862715231@nixpkgs.nixlore.dev>
In-Reply-To: <341095.patch.972b1348dad9@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev> <341095.patch.972b1348dad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#discussion_r1862715231
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsteam/default.nix b/pkgs/build-support/fetchsteam/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  hash ? lib.fakeHash,
> +}:
> +
> +runCommand name
> +  {
> +    nativeBuildInputs = [ depotdownloader ];
> +
> +    env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

```suggestion
    env = {
      DEPOT_DOWNLOADER_ARGS = toString (
        [
          "-app"
          (toString app)
          "-depot"
          (toString depot)
          "-manifest"
          (toString manifest)
          "-loginid"
          # From DepotDownloader help:
          #   -loginid <#> - a unique 32-bit integer Steam LogonID in decimal, required if running multiple instances of DepotDownloader concurrently.
          # We are running multiple instances of DepotDownloader concurrently, so this is required.
          # Setting this to the manifest mod 2^32 will almost always result in a deterministic unique value.
          # Nix doesn't have a builtin for mod, so we have to do it manually.
          (toString (manifest - (manifest / 4294967295) * 4294967295)
        ]
        ++ lib.optionals (branch != null) [ "-beta" branch ]
        ++ lib.optionals (language != null) [ "-language" language ]
        ++ lib.optionals lowViolence [ "-lowviolence" ]
        ++ lib.optional (fileList != [ ]) (
          lib.optionalString fileListRegex "regex:"
          + writeText "steam-file-list-${name}.txt" (lib.concatLines fileList)
        )
        ++ lib.optional debug "-debug"
      );

      SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
    };
```
We can clean up the conditional flag logic a bit by using a proper Nix structure

`stdenvNoCC.mkDerivation` could also be used here to make this more overridable -- similar to other fetchers
