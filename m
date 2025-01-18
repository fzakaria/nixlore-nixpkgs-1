From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `buildDotnetModule`: add support for installing pre-release tools
Date: Sat, 18 Jan 2025 02:23:01 +0000
Message-ID: <374663.c2599476965@nixpkgs.nixlore.dev>
In-Reply-To: <374663@nixpkgs.nixlore.dev>
References: <374663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374663#issuecomment-2599476965
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could also add the --prerelease tag unconditionally if that would be acceptable.

I can't think of a good reason not to do this in the install.  The version is pinned in the derivation.

Would specifying the version (`--version ${version}`) explicitly avoid the need for `--prerelease`?

Explicitly allowing prerelease versions could still be relevant for the update script:

```
# always skip prerelease versions for now
version=$(curl -fsSL "https://api.nuget.org/v3-flatcontainer/$nugetName/index.json" |
    jq -er '.versions | last(.[] | select(match("^[0-9]+\\.[0-9]+\\.[0-9]+$")))')
```
