From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Wed, 10 Jan 2024 07:44:56 +0000
Message-ID: <267311.c1884339641@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#issuecomment-1884339641
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eryngion error build murmur:
```
       … while calling 'dischargeProperties'

         at /home/user/works/src-nix/nixpkgs/lib/modules.nix:896:25:

          895|   */
          896|   dischargeProperties = def:
             |                         ^
          897|     if def._type or "" == "merge" then

       … while evaluating derivation 'murmur-1.4.287'
         whose name attribute is located at /home/user/works/src-nix/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'murmur-1.4.287'

         at /home/user/works/src-nix/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:392:7:

          391|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          392|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          393|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       … while evaluating derivation 'wrap-qt5-apps-hook'
         whose name attribute is located at /home/user/works/src-nix/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'depsTargetTargetPropagated' of derivation 'wrap-qt5-apps-hook'

         at /home/user/works/src-nix/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:403:7:

          402|       propagatedBuildInputs       = elemAt (elemAt propagatedDependencies 1) 1;
          403|       depsTargetTargetPropagated  = elemAt (elemAt propagatedDependencies 2) 0;
             |       ^
          404|

       … while evaluating derivation 'qtbase-5.15.11'
         whose name attribute is located at /home/user/works/src-nix/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'configureFlags' of derivation 'qtbase-5.15.11'

         at /home/user/works/src-nix/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:406:7:

          405|       # This parameter is sometimes a string, sometimes null, and sometimes a list, yuck
          406|       configureFlags =
             |       ^
          407|         configureFlags

       … while evaluating derivation 'qttranslations-5.15.11'
         whose name attribute is located at /home/user/works/src-nix/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'disallowedReferences' of derivation 'qttranslations-5.15.11'

         at /home/user/works/src-nix/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:514:7:

          513|     optionalAttrs (attrs ? disallowedReferences) {
          514|       disallowedReferences =
             |       ^
          515|         map unsafeDerivationToUntrackedOutpath attrs.disallowedReferences;

       error: value is a set while a list was expected
```
