From: "smkuehnhold" <smkuehnhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule seems to break when specifying the projectFile and setting packNupkg=true?
Date: Wed, 24 Jan 2024 22:36:46 +0000
Message-ID: <283430.c1909030469@nixpkgs.nixlore.dev>
In-Reply-To: <283430@nixpkgs.nixlore.dev>
References: <283430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283430#issuecomment-1909030469
X-GitHub-Login: smkuehnhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this `preinstall` hook to `buildDotnetModule` seems to make things work? Not sure if this is a good idea... Also it is clearly not portable to different targets/sdks, but yay build!

```nix
preInstall = ''
  mv bin/Release/net7.0/linux-x64/{*.dll,*.pdb} bin/Release/net7.0
'';
```
