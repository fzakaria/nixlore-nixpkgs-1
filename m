From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Couldn't find a valid ICU package installed on the system
Date: Thu, 27 Mar 2025 22:08:08 +0000
Message-ID: <393332.c2759577368@nixpkgs.nixlore.dev>
In-Reply-To: <393332@nixpkgs.nixlore.dev>
References: <393332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393332#issuecomment-2759577368
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried making a C# test project, and I still can't reproduce the problem: 

```
TextServer: Primary interface set to: "ICU / HarfBuzz / Graphite (Built-in)".
.NET: Initializing module...
ERROR: The host fxr folder does not exist: /nix/store/kxpqml1khqyhv75bc5ldb7rcyh89xm2w-dotnet-sdk-wrapped-8.0.114/host/fxr.
   at: try_get_path_from_dotnet_root (modules/mono/editor/hostfxr_resolver.cpp:327)
Found hostfxr: /nix/store/1nqkg50ljc7rxvhg58f8iws7nqb5mwxa-dotnet-sdk-8.0.114/share/dotnet/host/fxr/8.0.14/libhostfxr.so
.NET: hostfxr initialized
.NET: GodotPlugins initialized
```

I do have a fix for the error there, but it's not fatal.

Can you figure out exactly which commit of nixpkgs you're running?  I tired with `github:NixOS/nixpkgs/nixos-unstable#godot-mono`, but it doesn't match yours.
