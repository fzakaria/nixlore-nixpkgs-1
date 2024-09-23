From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfstudio: added version 2024.0.0
Date: Mon, 23 Sep 2024 19:41:05 +0000
Message-ID: <309526.c2369210838@nixpkgs.nixlore.dev>
In-Reply-To: <309526@nixpkgs.nixlore.dev>
References: <309526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309526#issuecomment-2369210838
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or is there another way to pull in this change?

Since someone else asked me how to install this while this has not been merged, here is how you can do this if you're using flakes:
Add repo of the pull request to your flake inputs:
```
inputs = {
  pdfstudioFlake.url = "github:daudi/nixpkgs/pdfstudio2024b";
};
```

And then in your nixos config, you can add this to your system packages:
```
{ pdfstudioFlake, ... }:
{
  environment.systemPackages = [ (import pdfstudio2024 { system = "x86_64-linux"; config.allowUnfree = true; }).pdfstudio2024 ];
}
```
