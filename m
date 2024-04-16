From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.openai: 1.17.0 -> 1.20.0
Date: Tue, 16 Apr 2024 22:00:39 +0000
Message-ID: <304363.rc1567985296@nixpkgs.nixlore.dev>
In-Reply-To: <304363.rc1567331823@nixpkgs.nixlore.dev>
References: <304363@nixpkgs.nixlore.dev> <304363.rc1567331823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304363#discussion_r1567985296
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulsar-client/default.nix b/pkgs/development/python-modules/pulsar-client/default.nix
> @@ -93,12 +93,12 @@ let
>        "3.12-aarch64-darwin" = getSrcFromPypi {
>          platform = "macosx_10_15_universal2";
>          dist = "cp312";
> -        hash = "sha256-9/jw/wr1oUD9pOadVAaMRL081iVMUXwVgnUMcG1UNvE=";
> +        hash = "sha256-Hgd6SDm+Pq094/BbTCRCadyi3wf0fOoLkFRMfp3BZC8=";

That hash was never correct. 

I can reproduce it on the aarch64-darwin community builder.

```bash
error: build of '/nix/store/2sxwrknkxw34z2p3s9a7007rjzwnvafh-pulsar_client-3.4.0-cp312-cp312-macosx_10_15_universal2.whl.drv' on 'ssh://fab@darwin-build-box.nix-community.org' failed: hash mismatch in fixed-output derivation '/nix/store/2sxwrknkxw34z2p3s9a7007rjzwnvafh-pulsar_client-3.4.0-cp312-cp312-macosx_10_15_universal2.whl.drv':
         specified: sha256-9/jw/wr1oUD9pOadVAaMRL081iVMUXwVgnUMcG1UNvE=
            got:    sha256-Hgd6SDm+Pq094/BbTCRCadyi3wf0fOoLkFRMfp3BZC8=
```

Hmmm, we have `pulsar-client` and `pulsar`. Looks like that renaming `pulsar` to `pulsar-client` would help to get rid of the wheel stuff as `pulsar` is using the source. I will try to get in touch with @gaelreyrol about this topic.
