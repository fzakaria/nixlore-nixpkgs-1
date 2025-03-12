From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support, nuget-to-json: `--netrc` passed to curl and no .netrc in $HOME causing fetch-deps failure
Date: Wed, 12 Mar 2025 18:14:52 +0000
Message-ID: <389194.c2718721064@nixpkgs.nixlore.dev>
In-Reply-To: <389194@nixpkgs.nixlore.dev>
References: <389194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389194#issuecomment-2718721064
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, I just hit this same problem:

```
++ curl --compressed --netrc -fL https://pkgs.dev.azure.com/dnceng/public/_packaging/dotnet-public/nuget/v3/index.json
++ jq -r '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"'
curl: (26) .netrc error: no such file
+ base_address=
```

It took me ages to track down because I had a failing update script, but only when running in `firejail`, and there were multiple layers (curl -s flag, msbuild) stopping the message from being visible.

First of all I'm going to make sure it's using `-sS`.

It looks like there's a new `--netrc-optional` flag which should do the trick.  This broke my dotnet updates, so I'll include it with that PR, provided nobody beats me to it.
