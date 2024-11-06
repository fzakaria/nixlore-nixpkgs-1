From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CPEs in package metadata for better vulnerability tracking
Date: Wed, 06 Nov 2024 17:13:36 +0000
Message-ID: <354012.c2460345237@nixpkgs.nixlore.dev>
In-Reply-To: <354012@nixpkgs.nixlore.dev>
References: <354012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354012#issuecomment-2460345237
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius do I understand you correctly that you want something like this:
> 
> ```nix
> meta = {
>   sbom = {
>     cpe = {
>       vendor = "systemd_project"
>       # Maybe the version or some other field needs to be manipulated for CPEs specifically
>       # version = "v${version}"
>     };
>   };
> };
> ```

More something like:

```nix
meta = {
    # names are tentative
    tracking-information.v1 = {
       vendor = "systemd_project";
       supportedSystems = platforms;
       featureSets = mesonFlagsToFeatureSets mesonFlags;
    };
 ```

on each drv

*AND* then, in a private detail meta API:

```nix
meta.cpe = lib.deriveCPE meta.tracking-information;
```

`deriveCPE` is private API that we control, `tracking-information` is a public API that we tell people to populate progressively.

v1: we list what we need to implement `deriveCPE` in the most useful way.
