From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnetCorePackages: ICU issues in several versions of NixOS
Date: Sun, 04 May 2025 09:46:15 +0000
Message-ID: <403945.c2849114485@nixpkgs.nixlore.dev>
In-Reply-To: <403945@nixpkgs.nixlore.dev>
References: <403945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403945#issuecomment-2849114485
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, I found the issue. Still maybe a bug. But a bit different. My bad.

I was running OmniSharp in a flake repo setup with an `.envrc`. This flake has a version of dotnet that is unstable.

So, the issue is not that the stable OmniSharp is broken full stop, but that the stable OmniSharp is broken in the use case where stable OmniSharp is used with an unstable dotnet runtime.

I was using OmniSharp with helix in home-manager like this:
```nix
 programs.helix = {
    enable = true;
    extraPackages = with pkgs; [
      netcoredbg # csharp
      omnisharp-roslyn # csharp
      #...
  ];
};
```

I guess the question is whether it is worth it (or possible) to fix it.

If not, is there a suggested way to make OmniSharp available to helix? Would it just have to be added to the flake?
