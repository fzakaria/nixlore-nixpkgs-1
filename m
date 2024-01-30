From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.hasPkgConfigModules: misc fixes
Date: Tue, 30 Jan 2024 17:10:19 +0000
Message-ID: <284652.rc1471637246@nixpkgs.nixlore.dev>
In-Reply-To: <284652.rc1469281732@nixpkgs.nixlore.dev>
References: <284652@nixpkgs.nixlore.dev> <284652.rc1469281732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284652#discussion_r1471637246
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
> @@ -30,18 +30,19 @@ runCommand testName {
>          }
>          package.meta;
>    } ''
> +    touch "$out"

I see.

What about

```nix
if moduleNames == [ ]
then lib.warn "hasPkgConfigModules: No modules specified for ${package.name}" pkgs.emptyFile # (or `null`?)
else runCommandNoCC …
```

The passthru stuff shouldn't show up in ofborg and I think it's a bit clearer and avoids useless derivations.
