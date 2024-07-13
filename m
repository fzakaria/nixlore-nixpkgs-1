From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strip NuGet.org signatures from downloaded nupkg files
Date: Sat, 13 Jul 2024 16:13:26 +0000
Message-ID: <326345.c2226977017@nixpkgs.nixlore.dev>
In-Reply-To: <326345@nixpkgs.nixlore.dev>
References: <326345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326345#issuecomment-2226977017
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, just tested that empirically:

* [built a package](https://github.com/Smaug123/nix-nuget-pack-demo/blob/4e94df60b11f2931e005dfb1115df02a174f0a2b/flake.nix#L87-L100)
* observed its SHA by `sha256sum ~/Documents/GitHub/TestNuget/result` to be `f503214402c5a73e6e95811b39b58c06d9a189fd4dc06f1237a4708fb9236aff`
* copied and renamed the result to `WoofWare.Test.Thing.0.0.3.nupkg`
* did a vanilla `dotnet nuget push 'WoofWare.Test.Thing.*.nupkg' --source https://api.nuget.org/v3/index.json --api-key BLAH` interactively on that (note that this is an unlisted package name which I keep around for test purposes, so it won't show up on a NuGet.org search)
* waited for it to propagate to NuGet.

Then consumed it using the nixpkgs at https://github.com/NixOS/nixpkgs/pull/326785 (commit a6e32ac9bf59628fb17359d8f448161213d47cde), and observed that indeed the version that made it through `fetchNuget` is identically equal to the one I pushed:

```
> sha256sum /nix/store/llilh0vaf5n20ir22znb5zpaqab5y82a-WoofWare.Test.Thing.0.0.3.nupkg
f503214402c5a73e6e95811b39b58c06d9a189fd4dc06f1237a4708fb9236aff   /nix/store/llilh0vaf5n20ir22znb5zpaqab5y82a-WoofWare.Test.Thing.0.0.3.nupkg
```

So as far as I have been able to test so far, that PR does indeed make the NuGet package source-independent.
