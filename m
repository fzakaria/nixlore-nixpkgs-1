From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose update.sh under generate-dotnet-sdk
Date: Thu, 08 May 2025 15:36:50 +0000
Message-ID: <405282.c2863486441@nixpkgs.nixlore.dev>
In-Reply-To: <405282@nixpkgs.nixlore.dev>
References: <405282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405282#issuecomment-2863486441
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to do this:
```
    let mkWrapper = callPackage <nixpkgs/pkgs/development/compilers/dotnet/wrapper.nix> {};
    in mkWrapper "sdk" dotnetCorePackages.sdk_8_0-bin.unwrapped
```
I'm not against exposing the wrapper in the package attrset.  Another option might be to make the wrapper function overridable.

Also as GGG-KILLER mentioned, you might want to look at dotnet/update.sh.  You can do `update.sh -o dotnet.nix [runtime version]` for a whole runtime with multiple SDKs, or `update.sh -o dotnet.nix --sdk [sdk version]` for a single SDK.

None of this is well documented for use outside of nixpkgs, but we can improve that if you find it useful.
