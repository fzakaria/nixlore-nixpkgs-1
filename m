From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-htpc: init at 1.71.1
Date: Thu, 28 Aug 2025 21:41:55 +0000
Message-ID: <400661.c3235021774@nixpkgs.nixlore.dev>
In-Reply-To: <400661@nixpkgs.nixlore.dev>
References: <400661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400661#issuecomment-3235021774
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Really want to remove the extra nixpkgs from my config.

@Notarin You might be interested in https://github.com/gepbird/nixpkgs-patcher :wink: 

After installing that, you can add this PR as a flake input, then use `pkgs.plex-htpc`:

```nix
{
    inputs.nixpkgs-patch-plex-htpc-init = {
      url = "https://github.com/NixOS/nixpkgs/pull/400661.diff";
      flake = false;
    };
}
```
