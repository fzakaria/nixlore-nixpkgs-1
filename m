From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Tue, 10 Sep 2024 21:28:55 +0000
Message-ID: <341095.rc1752746732@nixpkgs.nixlore.dev>
In-Reply-To: <341095.patch.972b1348dad9@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev> <341095.patch.972b1348dad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#discussion_r1752746732
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsteam/default.nix b/pkgs/build-support/fetchsteam/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      ${
> +        lib.optionalString (fileList != [ ]) (
> +          (lib.optionalString fileListRegex "regex:")
> +          + (writeText "steam-file-list-${name}.txt" (lib.concatStringsSep "\n" fileList))
> +        )
> +      } \
> +      ${lib.optionalString debug "-debug"} \
> +      -loginid ${toString (manifest - (manifest / 4294967295) * 4294967295)} \

```suggestion
      -loginid ${toString (manifest - (manifest / 4294967295) * 4294967295)} \
```
There should probably be a comment as to why this is done?
