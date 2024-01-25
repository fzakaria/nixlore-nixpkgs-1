From: "nonnull-ca" <nonnull-ca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl-sdr-blog: init at 1.3.4
Date: Thu, 25 Jan 2024 00:12:43 +0000
Message-ID: <283280.c1909132976@nixpkgs.nixlore.dev>
In-Reply-To: <283280@nixpkgs.nixlore.dev>
References: <283280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283280#issuecomment-1909132976
X-GitHub-Login: nonnull-ca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for this!

I can confirm that the package itself works as expected (via `nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/pull/283280/head.tar.gz -p rtl-sdr-blog` - I was able to pick up a radio station with `rtl_fm` as a quick test.). Be aware I did not really test the udev rules portion, as the machine in question already has it unlocked.

I did note the following while building:

```
substituteStream(): WARNING: pattern 'MODE:="0666"' doesn't match anything in file 'rtl-sdr.rules'
```
```
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_CXX_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    WITH_RPC

```

That being said: `rtl-sdr` (and `rtl-sdr-blog`) is more of a library than a standalone utility. I'm using `rtl-sdr-blog` not for itself, but for a downstream package that depends on `rtl-sdr` - in my case [rtl_433](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/radio/rtl_433/default.nix#L18). My current approach is to just do an outright package override as I mentioned in the other ticket. Is there a straightforward way to handle this?
