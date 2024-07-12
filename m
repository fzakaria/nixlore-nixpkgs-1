From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: July 2024 releases
Date: Fri, 12 Jul 2024 01:51:25 +0000
Message-ID: <326130.rc1674987320@nixpkgs.nixlore.dev>
In-Reply-To: <326130.patch.86db49c704f9@nixpkgs.nixlore.dev>
References: <326130@nixpkgs.nixlore.dev> <326130.patch.86db49c704f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326130#discussion_r1674987320
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beatsabermodmanager/deps.nix b/pkgs/by-name/be/beatsabermodmanager/deps.nix
> @@ -96,4 +96,16 @@
>    (fetchNuGet { pname = "Tmds.DBus.Protocol"; version = "0.13.0"; sha256 = "1r5lc8x3iq795l7vnyzs3shvpqz92fldkayvkqmrfjxnqmy0w3kg"; })
>    (fetchNuGet { pname = "Tmds.DBus.SourceGenerator"; version = "0.0.2"; sha256 = "03q0fja30216npb3hd39iapr9psriz2k35lymaf4921195y40fiq"; })
>    (fetchNuGet { pname = "XamlNameReferenceGenerator"; version = "1.6.1"; sha256 = "0348gj9g5rl0pj2frx4vscj6602gfyn9ba3i1rmfcrxh9jwwa09m"; })
> +
> +  # HACK: I've manually added these because they are needed to build with sdk 7,

FYI @Atemu 

If I run `fetch-deps` the package fails to build.  Presumably due to upgrading avalonia?

```
source/BeatSaberModManager/Avalonia.NameGenerator/Avalonia.NameGenerator.AvaloniaNameSourceGenerator/BeatSaberModManager.Views.Pages.IntroPage.g.cs(18,21): error CS0111: Type 'IntroPage' already defines a member called 'InitializeComponent' with the same parameter types [source/BeatSaberModManager/BeatSaberModManager.csproj]
```
