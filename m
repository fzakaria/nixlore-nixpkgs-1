From: "tek" <tek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: semaphore-compat-1.0.0
Date: Thu, 13 Feb 2025 02:21:59 +0000
Message-ID: <380815.c2655284256@nixpkgs.nixlore.dev>
In-Reply-To: <380815@nixpkgs.nixlore.dev>
References: <380815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380815#issuecomment-2655284256
X-GitHub-Login: tek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the issue of hix using the project's nixpkgs for the CLI app. Until I've published a release, you can get the same effect with:

```nix
{
  internal.hixCli.ghc.nixpkgs = lib.mkForce (builtins.fetchTarball {
    url = "https://github.com/nixos/nixpkgs/archive/e913ae340076bbb73d9f4d3d065c2bca7caafb16.tar.gz";
    sha256 = "07qjibn85hc6p8c7lwg00fwpyqjlmaxncz9wa2l6qpy1hsk51k8f";
  });
```
