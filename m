From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] podman-desktop: 0.12.0 -> 1.13.2
Date: Fri, 27 Sep 2024 15:19:13 +0000
Message-ID: <343648.c2379530090@nixpkgs.nixlore.dev>
In-Reply-To: <343648@nixpkgs.nixlore.dev>
References: <343648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343648#issuecomment-2379530090
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `passthru` tests for linux fail with permission denied when building the Electron bundle too:

```
  ⨯ EACCES: permission denied, open '/build/source-patched/dist/linux-unpacked/podman-desktop'  failedTask=build stackTrace=Error: EACCES: permission denied, open '/build/source-patched/dist/linux-unpacked/podman-desktop'
```

I wonder if perhaps the "ugly hack" to fix it with `chmod` will have to be applied for all platforms.
