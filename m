From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Utility suggestion: fetchPatchFromGitHub
Date: Wed, 27 Mar 2024 04:15:10 +0000
Message-ID: <299393.c2021892653@nixpkgs.nixlore.dev>
In-Reply-To: <299393@nixpkgs.nixlore.dev>
References: <299393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299393#issuecomment-2021892653
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm somewhat on the fence about this, I don't think the added attributes to juggle really add much in terms of readability versus `fetchpatch`, given GitHub's convenient patch URLs.

```nix
fetchPatchFromGitHub {
  name = "fix-gcc13-build";
  owner = "InsightSoftwareConsortium";
  repo = "ITK";
  rev = "9a719a0d2f5f489eeb9351b0ef913c3693147a4f";
  hash = "sha256-dDyqYOzo91afR8W7k2N64X6l7t6Ws1C9iuRkWHUe0fg=";
}
```

doesn't really look much better compared to:

```nix
fetchpatch {
  name = "fix-gcc13-build";
  url = "https://github.com/InsightSoftwareConsortium/ITK/commit/9a719a0d2f5f489eeb9351b0ef913c3693147a4f.patch";
  hash = "sha256-dDyqYOzo91afR8W7k2N64X6l7t6Ws1C9iuRkWHUe0fg=";
}
```
