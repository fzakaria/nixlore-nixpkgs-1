From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `finalAttrs.src.tag` breaks if `src` is overriden to use `rev`
Date: Fri, 17 Apr 2026 14:50:25 +0000
Message-ID: <367739.c4269055475@nixpkgs.nixlore.dev>
In-Reply-To: <367739@nixpkgs.nixlore.dev>
References: <367739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-4269055475
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can understand why it's weird for `meta.changelog` to depend on `src`, but why does this[ break eval](https://github.com/NixOS/nixpkgs/pull/510587/checks)? And only on some architectures...
In https://github.com/NixOS/nixpkgs/pull/510587, I get this:
```
error:
       … while querying the derivation named 'python3.13-irrd-4.5.2'
.....
error: attribute 'tag' missing
       at /home/jack/.cache/nixpkgs-review/rev-b7d905d79dc04086166c858a67232e43f550c7fc/nixpkgs/pkgs/development/python-modules/ariadne/default.nix:84:60:
           83|     homepage = "https://ariadnegraphql.org";
           84|     changelog = "https://github.com/mirumee/ariadne/blob/${finalAttrs.src.tag}/CHANGELOG.md";
             |                                                            ^
```
but the build succeeds...
`nix build -f . irrd --print-out-paths`
`/nix/store/r62r62ck59y134xlpwll5y0cf3qd6y4l-python3.13-irrd-4.5.2`
and
```nix
buildPythonPackage (finalAttrs: {
  pname = "ariadne";
  version = "0.29.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "mirumee";
    repo = "ariadne";
    tag = finalAttrs.version;    <------------ and the tag exists
 .....
  };
```
