From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nuget-to-nix` fails only via `fetch-deps` on certain .NET project
Date: Mon, 16 Dec 2024 14:44:27 +0000
Message-ID: <363497.c2545815584@nixpkgs.nixlore.dev>
In-Reply-To: <363497@nixpkgs.nixlore.dev>
References: <363497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363497#issuecomment-2545815584
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably just needs:
```
  preConfigureNuGet = ''
    # This should really be in the upstream nuget.config
    dotnet nuget add source https://api.nuget.org/v3/index.json \
      -n nuget.org --configfile nuget.config
  '';
```
>  Probably an issue in our setup (as by default that should be there unless there's a <clear/> at the start).

This was done intentionally, under the assumption that a project shouldn't depend on the sources in the user's config.
