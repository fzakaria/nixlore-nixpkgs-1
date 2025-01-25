From: "aewatt95" <aewatt95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ardour
Date: Sat, 25 Jan 2025 16:27:39 +0000
Message-ID: <376099.c2614021368@nixpkgs.nixlore.dev>
In-Reply-To: <376099@nixpkgs.nixlore.dev>
References: <376099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376099#issuecomment-2614021368
X-GitHub-Login: aewatt95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may have something to do with the [c++ standard](https://github.com/NixOS/nixpkgs/blob/0aa475546ed21629c4f5bbf90e38c846a99ec9e9/pkgs/applications/audio/ardour/default.nix#L163) used. 

As per [this thread](https://discourse.ardour.org/t/source-builders-git-master-is-now-an-unstable-pre-release-branch/110857/10) in the ardour forum by Paul Davis, C++17 is required.

I am trying to build the package with 

```
...
wafConfigureFlags = [
    "--cxx17"
...
```

Lets see if this helps.

Edit: The build was successful and ardour starts.
