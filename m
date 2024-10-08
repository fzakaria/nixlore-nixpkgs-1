From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: fix build on Darwin
Date: Tue, 08 Oct 2024 23:21:31 +0000
Message-ID: <347008.c2400979777@nixpkgs.nixlore.dev>
In-Reply-To: <347008@nixpkgs.nixlore.dev>
References: <347008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347008#issuecomment-2400979777
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode I assume I should be able to build like so (and the error is why you've changed to draft)?

```
$ nix build github:reckenrode/nixpkgs/push-tsyorulslxkw#espanso
error:
       … while calling the 'abort' builtin

         at /nix/store/y4xd7x400xq6d96shzarid481l6fcxip-source/lib/customisation.nix:269:13:

          268|        # which is especially relevant with allowAliases = false
          269|        else abort "lib.customisation.callPackageWith: ${error}";
             |             ^
          270|

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "apple-sdk_11" at /nix/store/y4xd7x400xq6d96shzarid481l6fcxip-source/pkgs/
applications/office/espanso/default.nix:21'
```
