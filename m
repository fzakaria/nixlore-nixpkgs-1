From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mpl-scatter-density: fix build
Date: Sun, 04 May 2025 11:29:25 +0000
Message-ID: <404092.c2849161389@nixpkgs.nixlore.dev>
In-Reply-To: <404092@nixpkgs.nixlore.dev>
References: <404092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404092#issuecomment-2849161389
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to set `writableTmpDirAsHomeHook` in `nativeCheckInputs`:
```
mkdir -p failed for path /homeless-shelter/.matplotlib: [Errno 30] Read-only file system: '/homeless-shelter'
```

although, i got this failure on `aarch64-darwin`:

```
mpl_scatter_density/tests/test_scatter_density_artist.py Fatal Python error: Illegal instruction
```
