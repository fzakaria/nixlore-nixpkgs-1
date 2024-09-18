From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arti: 1.2.6 -> 1.2.7
Date: Wed, 18 Sep 2024 21:00:11 +0000
Message-ID: <342418.rc1765715727@nixpkgs.nixlore.dev>
In-Reply-To: <342418.rc1764304157@nixpkgs.nixlore.dev>
References: <342418@nixpkgs.nixlore.dev> <342418.rc1764304157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342418#discussion_r1765715727
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/arti/default.nix b/pkgs/tools/security/arti/default.nix
> @@ -10,18 +10,18 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "arti";
> -  version = "1.2.6";
> +  version = "1.2.7";

This looks to be the cause of a test that was enabled right before the release. Gave a try to patch this, but for now, the second patch is failing to apply:

```
  patches = [
    # This makes the event debouncing optional, and disables it in the tests
    (fetchpatch {
      url = "https://gitlab.torproject.org/tpo/core/arti/-/merge_requests/2387.patch";
      hash = "sha256-733eH9t6BBp3kjFbvJZvS4CElM0ds3s3i1sMPwJSl5g=";
    })
    # Temporarily disable a flaky test
    (fetchpatch {
      url = "https://gitlab.torproject.org/tpo/core/arti/-/merge_requests/2391.patch";
      hash = "sha256-ecJltiZGoYv73iemxXI2N8pT83zSZXVjHJJpzk2fD7U=";
    })
  ];
```
