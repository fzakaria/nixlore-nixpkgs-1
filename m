From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox*: fix collisions due to identical `binaryName`
Date: Thu, 20 Jun 2024 10:07:01 +0000
Message-ID: <294971.rc1647332622@nixpkgs.nixlore.dev>
In-Reply-To: <294971.patch.57c6062191ff@nixpkgs.nixlore.dev>
References: <294971@nixpkgs.nixlore.dev> <294971.patch.57c6062191ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294971#discussion_r1647332622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -62,6 +63,7 @@
>  
>    firefox-devedition = buildMozillaMach rec {
>      pname = "firefox-devedition";
> +    binaryName = "firefox-developer-edition";

```suggestion
    pname = "firefox-developer-edition";
```

And I think we could probably fallback to pname if no binaryName is set, since now most of them are matching
