From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mockoon: 6.1.0 -> 8.1.1
Date: Wed, 01 May 2024 04:17:08 +0000
Message-ID: <306091.c2087951416@nixpkgs.nixlore.dev>
In-Reply-To: <306091@nixpkgs.nixlore.dev>
References: <306091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306091#issuecomment-2087951416
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/38c01297e7ec11f7b9e3f2cae7d6fcec6cc767ec/doc/stdenv/stdenv.chapter.md?plain=1#L516-L523

So here, we can see that nix-update-script is just a wrapper for [nix-update](https://github.com/Mic92/nix-update). There, we can see that it detects a host of different sources,  including github. So why doesn't it work?

```
  src = fetchurl {
    url = "https://github.com/mockoon/mockoon/releases/download/v${version}/mockoon-${version}.x86_64.AppImage";
    hash = "sha256-mhUjV8yFXS76kJDj28VeIv4/PlnKos/Ugo9k3RHnRaM=";
  };
```
Here, you're passing in the raw URL, and nix has no idea that it's getting a github link -- this could be from google.com as far as it's concerned. So `update-script` doesn't affect it. The way that we make nix that it's getting a github source is by using `fetchFromGithub`.


```
  src = fetchFromGitHub {
    owner = "mockoon";
    repo = "mockoon";
    rev = "8.0.0";
    hash = "sha256-whatever";
  };
```

Here's the issue though, it can't get the prebuilt binary this way, only the source. So how do we get around this?

We could either 
  - make our own script, and pass that to `passthru.updateScript`
  - build from source
 
The easier approach is to create a custom script, something that takes the JSON of the github tags and replaces the string, like here https://github.com/NixOS/nixpkgs/blob/38c01297e7ec11f7b9e3f2cae7d6fcec6cc767ec/pkgs/applications/finance/denaro/update.sh#L8. 

The better approach is to build from source, something that I'd have to look into later. It doesn't seem that mockoon gives build instructions, so this might be a challenge. That said, as for the `.deb`, `amd64` is `x86_64`, so you could just use that one. But since it's open source, we should build from source wherever we can, for security reasons. (I know `xzutils` but it's still good advice)
